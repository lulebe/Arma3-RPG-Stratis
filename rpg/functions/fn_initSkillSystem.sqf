params [["_unit", objNull]];

if (!hasInterface || {isNull _unit} || {!local _unit} || {!(_unit isEqualTo player)}) exitWith {};

if !(_unit getVariable ["RPG_skillGetInHandlerAdded", false]) then {
    _unit setVariable ["RPG_skillGetInHandlerAdded", true];
    _unit addEventHandler ["GetInMan", {
        params ["_unit", "_role", "_vehicle"];
        [_unit, _vehicle, false] spawn RPG_fnc_enforceSeatAccess;
    }];
    _unit addEventHandler ["SeatSwitchedMan", {
        params ["_unit1", "_unit2", "_vehicle"];
        [player, _vehicle, true] spawn RPG_fnc_enforceSeatAccess;
    }];
};

if !(_unit getVariable ["RPG_skillFiredHandlerAdded", false]) then {
    _unit setVariable ["RPG_skillFiredHandlerAdded", true];
    _unit addEventHandler ["FiredMan", {
        params ["_unit", "_weapon", "_muzzle", "_mode", "_ammo", "_magazine", "_projectile"];

        if !(missionNamespace getVariable ["RPG_clientStateReceived", false]) exitWith {};

        // Personal weapons also count when fired from a passenger seat; vehicle weapons are gated by seat.
        private _isPersonalWeapon = vehicle _unit isEqualTo _unit ||
            {_weapon in [primaryWeapon _unit, secondaryWeapon _unit, handgunWeapon _unit]};
        private _ammoConfig = configFile >> "CfgAmmo" >> _ammo;
        // An underbarrel grenade launcher counts as a grenade, not as the rifle it is on.
        private _isUnderbarrelGrenade = _weapon isEqualTo primaryWeapon _unit &&
            {_muzzle isNotEqualTo _weapon} &&
            {toLower getText (_ammoConfig >> "simulation") isNotEqualTo "shotbullet"};
        private _requirement = if (_isUnderbarrelGrenade) then {
            ["explosives", 1]
        } else {
            [_weapon] call RPG_fnc_getWeaponSkill
        };
        _requirement params ["_requiredSkill", "_requiredRank"];
        private _isDenied = _isPersonalWeapon &&
            {([_requiredSkill] call RPG_fnc_getSkillRank) < _requiredRank};

        private _isExplosiveAmmo = isClass _ammoConfig && {
            getNumber (_ammoConfig >> "explosive") > 0 &&
            {getNumber (_ammoConfig >> "indirectHit") > 0}
        };
        if (
            !_isDenied &&
            {_isPersonalWeapon} &&
            {_isExplosiveAmmo} &&
            {(["explosives"] call RPG_fnc_getSkillRank) < 1}
        ) then {
            _requiredSkill = "explosives";
            _requiredRank = 1;
            _isDenied = true;
        };

        if (_isDenied) then {
            if (!isNull _projectile) then {
                deleteVehicle _projectile;
            };
            [
                "TRAINING NEEDED",
                format [
                    "That weapon requires %1 rank %2.",
                    RPG_skillNames getOrDefault [_requiredSkill, _requiredSkill],
                    _requiredRank
                ],
                "rpg\ui\images\lock_ca.paa",
                [0.92, 0.42, 0.34, 1]
            ] call RPG_fnc_showNotice;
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
                    [_unit] call RPG_fnc_enforceDroneAccess;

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
                            (["stamina"] call RPG_fnc_getSkillRank) * RPG_fatigueReductionPerStaminaRank;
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
