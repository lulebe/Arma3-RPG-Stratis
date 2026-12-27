params [["_unit", objNull]];

if (!hasInterface || {isNull _unit} || {!local _unit}) exitWith {};

if !("FirstAidKit" in items _unit) then {
    _unit addItem "FirstAidKit";
};

if !(_unit getVariable ["RPG_medicalHandlerAdded", false]) then {
    _unit setVariable ["RPG_medicalHandlerAdded", true];
    _unit addEventHandler ["HandleDamage", {
        params ["_unit", "_selection", "_damage", "_source", "_projectile"];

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

        private _oldUnitDamage = damage _unit;
        private _oldSelectionDamage = if (_selection isEqualTo "") then {
            _oldUnitDamage
        } else {
            _unit getHitPointDamage _selection
        };
        private _damageMultiplier = if (_isExplosive) then {
            RPG_explosiveDamageMultiplier
        } else {
            RPG_nonExplosiveDamageMultiplier
        };
        if (_damage < _oldSelectionDamage) exitWith {
            _damage
        };
        private _damageIncrease = ((_damage - _oldSelectionDamage) max 0) * _damageMultiplier;
        if (_isExplosive) then {
            _damageIncrease = _damageIncrease min RPG_explosiveDamageIncrementCap;
        } else {
            _damageIncrease = _damageIncrease min RPG_nonExplosiveDamageIncrementCap;
        };
        // Applied after the caps, so every Strength rank lowers the damage of any hit.
        _damageIncrease = _damageIncrease * (1 - (["strength"] call RPG_fnc_getSkillRank) * RPG_damageReductionPerStrengthRank);
        private _adjustedSelectionDamage = (_oldSelectionDamage + _damageIncrease) min 1;
        private _adjustedUnitDamage = if (_selection isEqualTo "") then {
            _adjustedSelectionDamage
        } else {
            (_oldUnitDamage + _damageIncrease) min 1
        };
        if (_adjustedUnitDamage > _oldUnitDamage) then {
            _unit setVariable ["RPG_lastDamageAt", time];
        };

        if (_unit getVariable ["RPG_dialogueProtected", false]) exitWith {
            _oldSelectionDamage
        };

        if (_unit getVariable ["RPG_localDowned", false]) exitWith {
            _oldSelectionDamage
        };

        if (
            _adjustedUnitDamage >= RPG_downedDamageThreshold ||
            {_oldUnitDamage >= RPG_downedDamageThreshold} ||
            {_damage >= 1}
        ) then {
            _unit setVariable ["RPG_localDowned", true];
            _unit allowDamage false;
            if !(_unit getVariable ["RPG_downedCaptiveSaved", false]) then {
                _unit setVariable ["RPG_downedCaptiveBefore", captive _unit];
                _unit setVariable ["RPG_downedCaptiveSaved", true];
            };
            _unit setCaptive true;
            _unit setUnconscious true;
            _unit setDamage 0.95;
            if (isServer) then {
                [_unit] call RPG_fnc_registerDowned;
            } else {
                [_unit] remoteExecCall ["RPG_fnc_registerDowned", 2];
            };
            _oldSelectionDamage
        } else {
            // A single body part at full damage would kill the player without the downed state.
            _adjustedSelectionDamage min RPG_downedDamageThreshold
        };
    }];
};

// These timers use "time", which a savegame restores, and not diag_tickTime, which restarts with the game.
if !(_unit getVariable ["RPG_medicalRegenStarted", false]) then {
    _unit setVariable ["RPG_medicalRegenStarted", true];
    _unit setVariable ["RPG_lastDamageAt", time];
    _unit setVariable ["RPG_nextRegenAt", time + RPG_healthRegenDelaySeconds];

    [_unit] spawn {
        params ["_unit"];
        while {alive _unit} do {
            sleep 1;
            if (
                !(_unit getVariable ["RPG_localDowned", false]) &&
                {damage _unit > 0} &&
                {time >= (_unit getVariable ["RPG_nextRegenAt", 0])} &&
                {time - (_unit getVariable ["RPG_lastDamageAt", 0]) >= RPG_healthRegenDelaySeconds}
            ) then {
                private _regenAmount = RPG_healthRegenAmount *
                    (1 + (["strength"] call RPG_fnc_getSkillRank) * RPG_healthRegenIncreasePerStrengthRank);
                _unit setDamage ((damage _unit - _regenAmount) max 0);
                _unit setVariable ["RPG_nextRegenAt", time + RPG_healthRegenIntervalSeconds];
            };
        };
    };
};

if (_unit getVariable ["RPG_isDowned", false]) then {
    _unit setVariable ["RPG_localDowned", true];
    _unit setUnconscious true;
};

if !(_unit getVariable ["RPG_selfReviveHoldActionAdded", false]) then {
    _unit setVariable ["RPG_selfReviveHoldActionAdded", true];
    private _medicalRank = ["medical"] call RPG_fnc_getSkillRank;
    private _reviveDuration = (RPG_reviveBaseSeconds * (0.5 ^ _medicalRank)) max RPG_reviveMinimumSeconds;
    private _holdActionId = [
        _unit,
        "<t color='#C5D79B'>Self-revive</t>",
        "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa",
        "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa",
        "_target getVariable ['RPG_isDowned', false] && {_this isEqualTo _target} && {'FirstAidKit' in items _this}",
        "true",
        {},
        {},
        {
            params ["_target", "_caller"];
            if (isServer) then {
                [_caller, _target] call RPG_fnc_requestRevive;
            } else {
                [_caller, _target] remoteExecCall ["RPG_fnc_requestRevive", 2];
            };
        },
        {},
        [],
        _reviveDuration,
        1000,
        false,
        true,
        true,
        1.5,
        "",
        ""
    ] call BIS_fnc_holdActionAdd;
    _unit setVariable ["RPG_selfReviveHoldActionId", _holdActionId];
};
[_unit] call RPG_fnc_refreshReviveHoldActions;

if (isNil "RPG_medicalActionScanStarted") then {
    RPG_medicalActionScanStarted = true;
    [] spawn {
        while {true} do {
            if (!isNull player) then {
                {
                    if (
                        _x isNotEqualTo player &&
                        {_x getVariable ["RPG_isDowned", false]} &&
                        {(_x getVariable ["RPG_teammateReviveUnit", objNull]) isNotEqualTo _x}
                    ) then {
                        private _medicalRank = ["medical"] call RPG_fnc_getSkillRank;
                        private _reviveDuration = (RPG_reviveBaseSeconds * (0.5 ^ _medicalRank)) max RPG_reviveMinimumSeconds;
                        private _holdActionId = [
                            _x,
                            "<t color='#C5D79B'>Revive teammate</t>",
                            "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa",
                            "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa",
                            "alive _target && {_target getVariable ['RPG_isDowned', false]} && {alive _this} && {!(_this getVariable ['RPG_isDowned', false])} && {_this distance _target <= RPG_reviveDistance} && {'FirstAidKit' in items _this}",
                            "alive _caller && {!(_caller getVariable ['RPG_isDowned', false])} && {_caller distance _target <= RPG_reviveDistance} && {'FirstAidKit' in items _caller}",
                            {},
                            {},
                            {
                                params ["_target", "_caller", "_actionId", "_arguments"];
                                if (isServer) then {
                                    [_caller, _target] call RPG_fnc_requestRevive;
                                } else {
                                    [_caller, _target] remoteExecCall ["RPG_fnc_requestRevive", 2];
                                };
                            },
                            {},
                            [],
                            _reviveDuration,
                            1000,
                            false,
                            true,
                            true,
                            1.5,
                            "",
                            ""
                        ] call BIS_fnc_holdActionAdd;
                        _x setVariable ["RPG_teammateReviveHoldActionId", _holdActionId];
                        _x setVariable ["RPG_teammateReviveUnit", _x];
                    };
                } forEach allPlayers;
            };
            sleep 2;
        };
    };
};
