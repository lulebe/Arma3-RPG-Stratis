params [["_unit", objNull, [objNull]]];

if (!hasInterface || {isNull _unit} || {!local _unit} || {!(_unit isEqualTo player)}) exitWith {};

if !(_unit getVariable ["RPG_skillGetInHandlerAdded", false]) then {
    _unit setVariable ["RPG_skillGetInHandlerAdded", true];
    _unit addEventHandler ["GetInMan", {
        params ["_unit", "_role", "_vehicle"];

        if (!hasInterface || {!(_unit isEqualTo player)} || {isNull _vehicle}) exitWith {};
        private _seatRole = if (_role isEqualType "") then {
            toLower _role
        } else {
            toLower (_role param [0, ""])
        };
        private _requiredSkill = "";
        private _requiredRank = 0;

        if (_seatRole isEqualTo "driver") then {
            _requiredSkill = if (_vehicle isKindOf "Air") then {"piloting"} else {"driving"};
            _requiredRank = 1;
        } else {
            if (_seatRole in ["turret", "gunner", "commander"]) then {
                _requiredSkill = if (_vehicle isKindOf "Air") then {"piloting"} else {"driving"};
                _requiredRank = 2;
            };
        };
        if (_requiredRank isEqualTo 0) exitWith {};

        [_unit, _vehicle, _requiredSkill, _requiredRank] spawn {
            params ["_unit", "_vehicle", "_requiredSkill", "_requiredRank"];
            private _syncDeadline = diag_tickTime + 10;
            waitUntil {
                sleep 0.1;
                (missionNamespace getVariable ["RPG_clientStateReceived", false]) ||
                {diag_tickTime >= _syncDeadline} ||
                {isNull _unit} ||
                {!alive _unit} ||
                {vehicle _unit isNotEqualTo _vehicle}
            };

            if (isNull _unit || {vehicle _unit isNotEqualTo _vehicle}) exitWith {};
            if !(missionNamespace getVariable ["RPG_clientStateReceived", false]) then {
                moveOut _unit;
                systemChat "Vehicle access is unavailable until character data is synchronized.";
            } else {
                private _rank = [_requiredSkill] call RPG_fnc_getSkillRank;
                if (_rank < _requiredRank) then {
                    moveOut _unit;
                    systemChat format [
                        "That seat requires %1 rank %2.",
                        _requiredSkill,
                        _requiredRank
                    ];
                };
            };
        };
    }];
};

if !(_unit getVariable ["RPG_skillFiredHandlerAdded", false]) then {
    _unit setVariable ["RPG_skillFiredHandlerAdded", true];
    _unit addEventHandler ["FiredMan", {
        params ["_unit", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile"];

        if !(missionNamespace getVariable ["RPG_clientStateReceived", false]) exitWith {};

        private _onFoot = vehicle _unit isEqualTo _unit;
        private _requiredSkill = [_weapon] call RPG_fnc_getWeaponSkill;
        private _isDenied = _onFoot &&
            {_requiredSkill isNotEqualTo ""} &&
            {([_requiredSkill] call RPG_fnc_getSkillRank) < 1};

        private _ammoConfig = configFile >> "CfgAmmo" >> _ammo;
        private _isExplosiveAmmo = isClass _ammoConfig && {
            getNumber (_ammoConfig >> "explosive") > 0 &&
            {getNumber (_ammoConfig >> "indirectHit") > 0}
        };
        if (
            !_isDenied &&
            {_onFoot} &&
            {_requiredSkill isNotEqualTo "launchers"} &&
            {_isExplosiveAmmo} &&
            {(["explosives"] call RPG_fnc_getSkillRank) < 1}
        ) then {
            _requiredSkill = "explosives";
            _isDenied = true;
        };

        if (_isDenied) then {
            if (!isNull _projectile) then {
                deleteVehicle _projectile;
            };
            systemChat format ["Requires %1 training to use that weapon.", _requiredSkill];
            [_unit] call RPG_fnc_enforceWeaponAccess;
        };
    }];
};

if !(missionNamespace getVariable ["RPG_skillMonitorStarted", false]) then {
    missionNamespace setVariable ["RPG_skillMonitorStarted", true];
    [] spawn {
        private _trackedUnit = objNull;
        private _previousFatigue = 0;

        while {hasInterface} do {
            private _unit = player;
            if (!isNull _unit && {local _unit} && {alive _unit}) then {
                private _sameUnit = _unit isEqualTo _trackedUnit;
                if (!_sameUnit) then {
                    _trackedUnit = _unit;
                    _previousFatigue = getFatigue _unit;
                };

                if (missionNamespace getVariable ["RPG_clientStateReceived", false]) then {
                    [_unit] call RPG_fnc_enforceWeaponAccess;

                    private _canRepairVehicles =
                        (["driving"] call RPG_fnc_getSkillRank) >= 3 ||
                        {(["piloting"] call RPG_fnc_getSkillRank) >= 3};
                    private _appliedRepairTrait = _unit getVariable [
                        "RPG_skillRepairTraitApplied",
                        -1
                    ];
                    if (_appliedRepairTrait isNotEqualTo _canRepairVehicles) then {
                        _unit setUnitTrait ["engineer", _canRepairVehicles];
                        _unit setVariable ["RPG_skillRepairTraitApplied", _canRepairVehicles];
                    };

                    private _fatigue = getFatigue _unit;
                    if (_sameUnit && {_fatigue > _previousFatigue}) then {
                        private _reduction =
                            (["stamina"] call RPG_fnc_getSkillRank) * RPG_fatigueReductionPerStaminaRank +
                            (["strength"] call RPG_fnc_getSkillRank) * RPG_fatigueReductionPerStrengthRank;
                        _reduction = _reduction min RPG_maxSkillFatigueReduction;
                        if (_reduction > 0) then {
                            _fatigue = _previousFatigue +
                                ((_fatigue - _previousFatigue) * (1 - _reduction));
                            _unit setFatigue _fatigue;
                        };
                    };
                    _previousFatigue = _fatigue;
                } else {
                    _previousFatigue = getFatigue _unit;
                };
            } else {
                _trackedUnit = objNull;
            };

            sleep RPG_skillEffectInterval;
        };
    };
};
