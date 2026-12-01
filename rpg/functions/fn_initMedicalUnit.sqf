params [["_unit", objNull, [objNull]]];

if (!hasInterface || {isNull _unit} || {!local _unit}) exitWith {};

if !("FirstAidKit" in items _unit) then {
    _unit addItem "FirstAidKit";
};

if !(_unit getVariable ["RPG_medicalHandlerAdded", false]) then {
    _unit setVariable ["RPG_medicalHandlerAdded", true];
    _unit addEventHandler ["HandleDamage", {
        params ["_unit", "_selection", "_damage"];

        private _projectile = _this param [4, ""];
        private _isExplosive = false;
        if (_projectile isEqualType "" && {_projectile isNotEqualTo ""}) then {
            private _ammoConfig = configFile >> "CfgAmmo" >> _projectile;
            if (isClass _ammoConfig) then {
                _isExplosive =
                    getNumber (_ammoConfig >> "explosive") > 0 ||
                    {getNumber (_ammoConfig >> "indirectHit") > 0} ||
                    {getNumber (_ammoConfig >> "indirectHitRange") > 0};
            };
        };

        private _oldDamage = if (_selection isEqualTo "") then {
            damage _unit
        } else {
            _unit getHitPointDamage _selection
        };
        private _damageMultiplier = if (_isExplosive) then {
            RPG_explosiveDamageMultiplier
        } else {
            RPG_nonExplosiveDamageMultiplier
        };
        private _damageIncrease = ((_damage - _oldDamage) max 0) * _damageMultiplier;
        if (_isExplosive) then {
            _damageIncrease = _damageIncrease min RPG_explosiveDamageIncrementCap;
        } else {
            _damageIncrease = _damageIncrease min RPG_nonExplosiveDamageIncrementCap;
        };
        private _adjustedDamage = _oldDamage + _damageIncrease;
        if (_adjustedDamage > _oldDamage) then {
            _unit setVariable ["RPG_lastDamageAt", diag_tickTime];
        };

        if (_unit getVariable ["RPG_dialogueProtected", false]) exitWith {
            _oldDamage
        };

        if (_unit getVariable ["RPG_localDowned", false]) exitWith {
            _oldDamage
        };

        if (
            _adjustedDamage >= RPG_downedDamageThreshold ||
            {damage _unit >= RPG_downedDamageThreshold}
        ) then {
            _unit setVariable ["RPG_localDowned", true];
            _unit setUnconscious true;
            if (isServer) then {
                [_unit] call RPG_fnc_registerDowned;
            } else {
                [_unit] remoteExecCall ["RPG_fnc_registerDowned", 2];
            };
            _oldDamage
        } else {
            _adjustedDamage
        };
    }];
};

if !(_unit getVariable ["RPG_medicalRegenStarted", false]) then {
    _unit setVariable ["RPG_medicalRegenStarted", true];
    _unit setVariable ["RPG_lastDamageAt", diag_tickTime];
    _unit setVariable ["RPG_nextRegenAt", diag_tickTime + RPG_healthRegenDelaySeconds];

    [_unit] spawn {
        params ["_unit"];
        while {alive _unit} do {
            sleep 1;
            if (
                !(_unit getVariable ["RPG_localDowned", false]) &&
                {damage _unit > 0} &&
                {diag_tickTime >= (_unit getVariable ["RPG_nextRegenAt", 0])} &&
                {diag_tickTime - (_unit getVariable ["RPG_lastDamageAt", 0]) >= RPG_healthRegenDelaySeconds}
            ) then {
                _unit setDamage ((damage _unit - RPG_healthRegenAmount) max 0);
                _unit setVariable ["RPG_nextRegenAt", diag_tickTime + RPG_healthRegenIntervalSeconds];
            };
        };
    };
};

if (_unit getVariable ["RPG_isDowned", false]) then {
    _unit setVariable ["RPG_localDowned", true];
    _unit setUnconscious true;
};

if !(_unit getVariable ["RPG_selfReviveActionAdded", false]) then {
    _unit setVariable ["RPG_selfReviveActionAdded", true];
    _unit addAction [
        "<t color='#C5D79B'>Self-revive</t>",
        {
            params ["_target", "_caller"];
            if (isServer) then {
                [_caller, _target] call RPG_fnc_requestRevive;
            } else {
                [_caller, _target] remoteExecCall ["RPG_fnc_requestRevive", 2];
            };
        },
        nil,
        1.5,
        false,
        true,
        "",
        "alive _target && {_target getVariable ['RPG_isDowned', false]} && {!(_target getVariable ['RPG_reviveInProgress', false])} && {player isEqualTo _target} && {'FirstAidKit' in items player} && {(allPlayers findIf {_x isNotEqualTo player && {alive _x} && {!(_x getVariable ['RPG_isDowned', false])} && {_x distance player <= RPG_reviveDistance}}) < 0}"
    ];
};

if (isNil "RPG_medicalActionScanStarted") then {
    RPG_medicalActionScanStarted = true;
    [] spawn {
        while {true} do {
            if (!isNull player) then {
                {
                    if (
                        _x isNotEqualTo player &&
                        {!(_x getVariable ["RPG_reviveActionAdded", false])}
                    ) then {
                        _x setVariable ["RPG_reviveActionAdded", true];
                        _x addAction [
                            "<t color='#C5D79B'>Revive teammate</t>",
                            {
                                params ["_target", "_caller"];
                                if (isServer) then {
                                    [_caller, _target] call RPG_fnc_requestRevive;
                                } else {
                                    [_caller, _target] remoteExecCall ["RPG_fnc_requestRevive", 2];
                                };
                            },
                            nil,
                            1.5,
                            false,
                            true,
                            "",
                            "alive _target && {_target getVariable ['RPG_isDowned', false]} && {!(_target getVariable ['RPG_reviveInProgress', false])} && {alive player} && {!(player getVariable ['RPG_isDowned', false])} && {player distance _target <= RPG_reviveDistance} && {'FirstAidKit' in items player}"
                        ];
                    };
                } forEach allPlayers;
            };
            sleep 2;
        };
    };
};
