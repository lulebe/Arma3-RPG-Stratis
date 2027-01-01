params [["_unit", objNull]];

if (!hasInterface || {isNull _unit} || {!local _unit}) exitWith {};

if !(_unit getVariable ["RPG_medicalHandlerAdded", false]) then {
    _unit setVariable ["RPG_medicalHandlerAdded", true];
    _unit addEventHandler ["HandleDamage", {
        // Arma calls this several times for one hit: for the overall damage (hit index -1) and for each
        // body part. _damage is the new total of that part, not the increase, and is not scaled yet.
        params ["_unit", "_selection", "_damage", "_source", "_projectile", "_hitIndex", "_instigator", "_hitPoint", "_directHit", "_context"];

        private _isOverall = _hitIndex < 0;
        private _oldDamage = if (_isOverall) then {damage _unit} else {_unit getHitIndex _hitIndex};

        if (_unit getVariable ["RPG_dialogueProtected", false] || {_unit getVariable ["RPG_localDowned", false]}) exitWith {
            _oldDamage
        };

        // Context 4 repeats the overall damage of the same hit. Do not count it twice.
        if (_context isEqualTo 4) exitWith {
            (_unit getVariable ["RPG_lastOverallDamage", [-1, 0]]) params ["_frame", "_overallDamage"];
            if (_frame isEqualTo diag_frameNo) then {_oldDamage max _overallDamage} else {_oldDamage}
        };

        if (_damage < _oldDamage) exitWith {
            _damage
        };

        private _isExplosive = false;
        if (_projectile isNotEqualTo "") then {
            private _ammoConfig = configFile >> "CfgAmmo" >> _projectile;
            _isExplosive =
                getNumber (_ammoConfig >> "explosive") > 0 ||
                {getNumber (_ammoConfig >> "indirectHit") > 0} ||
                {getNumber (_ammoConfig >> "indirectHitRange") > 0};
        };

        private _damageIncrease = if (_isExplosive) then {
            ((_damage - _oldDamage) * RPG_explosiveDamageMultiplier) min RPG_explosiveDamageIncrementCap
        } else {
            ((_damage - _oldDamage) * RPG_nonExplosiveDamageMultiplier) min RPG_nonExplosiveDamageIncrementCap
        };
        // Applied after the caps, so every Strength rank lowers the damage of any hit.
        _damageIncrease = _damageIncrease * (1 - (["strength"] call RPG_fnc_getSkillRank) * RPG_damageReductionPerStrengthRank);
        private _newDamage = _oldDamage + _damageIncrease;
        if (_damageIncrease > 0) then {
            _unit setVariable ["RPG_lastDamageAt", time];
        };

        // Arma kills a unit through its overall, head or body damage, not through its arms or legs.
        private _canKill = _isOverall || {(toLower _hitPoint) in ["hithead", "hitbody"]};
        // Falls, crashes and exploding vehicles that Arma counts as deadly always down the player. Bullets,
        // and blasts on foot, must not: their unscaled damage can be above 1 for a single hit.
        private _isDeadlyAccident = _damage >= 1 && {
            _projectile isEqualTo "" || {_isExplosive && {!isNull objectParent _unit}}
        };

        if (_canKill && {_newDamage >= RPG_downedDamageThreshold || {_isDeadlyAccident}}) then {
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
            _oldDamage
        } else {
            if (_isOverall) then {
                _unit setVariable ["RPG_lastOverallDamage", [diag_frameNo, _newDamage]];
            };
            _newDamage min RPG_downedDamageThreshold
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

if (isNil "RPG_medicalActionScanStarted") then {
    RPG_medicalActionScanStarted = true;
    [] spawn {
        while {true} do {
            if (!isNull player) then {
                call RPG_fnc_refreshReviveHoldActions;
            };
            sleep 2;
        };
    };
};
