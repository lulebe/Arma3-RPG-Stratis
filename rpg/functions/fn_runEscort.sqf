// Server, scheduled: moves the civilian of an escort quest (RPG_fnc_startEscortQuest) until he is safe, dead, or
// the quest is canceled.
params ["_giver", "_questId", "_person", "_name", "_goal"];

private _wasFollowing = false;
private _isSafe = false;
private _attackDistance = -1;
if (random 1 < RPG_civilianEscortAttackChance) then {
    _attackDistance = (_person distance2D _goal) * (0.4 + random 0.3);
};
private _lastPosition = getPosATL _person;
private _lastMoveTime = time;
private _nextSeatLine = 0;

while {!_isSafe && {alive _person} && {([_questId] call RPG_fnc_getQuestStatus) isEqualTo "active"}} do {
    sleep 2;
    // A conversation holds him in place.
    if (!alive _person || {(_person getVariable ["RPG_dialogueSession", 0]) isEqualType createHashMap}) then {continue};

    // Null: told to wait, or the player left the game. When his leader died or got too far away, he follows
    // another player beside him, or waits.
    private _leader = _person getVariable ["RPG_escortLeader", objNull];
    if (!isNull _leader && {!alive _leader || {(_leader distance2D _person) > RPG_civilianEscortLoseDistance}}) then {
        _leader = (allPlayers select {alive _x && {(_x distance2D _person) < 30}}) param [0, objNull];
        _person setVariable ["RPG_escortLeader", _leader];
    };

    private _vehicle = objectParent _person;
    if ((_person distance2D _goal) < 25 && {abs speed (vehicle _person) < 5}) then {
        _isSafe = true;
        continue;
    };

    private _isFollowing = !isNull _leader;
    if (_isFollowing isNotEqualTo _wasFollowing) then {
        _wasFollowing = _isFollowing;
        if (_isFollowing) then {
            [_questId, format ["Bring %1 to the marked house. He follows you and gets into your vehicle.", _name], _goal]
                call RPG_fnc_setCivilianQuestTask;
        } else {
            doStop _person;
            [_questId, format ["%1 is waiting for you. Go back and talk to him.", _name], getPosATL _person]
                call RPG_fnc_setCivilianQuestTask;
        };
    };
    if (!_isFollowing) then {
        if (!isNull _vehicle && {abs speed _vehicle < 5}) then {moveOut _person};
        continue;
    };

    if (_attackDistance >= 0 && {(_person distance2D _goal) < _attackDistance}) then {
        // Tries again in the next pass when there is no hidden place for them.
        if ([_questId, _leader, _goal] call RPG_fnc_spawnEscortAttackers) then {
            _attackDistance = -1;
            [_person, "escort_attack"] spawn RPG_fnc_civilianSay;
        };
    };

    private _leaderVehicle = objectParent _leader;
    if (!isNull _vehicle) then {
        if (_leaderVehicle isNotEqualTo _vehicle && {abs speed _vehicle < 5}) then {
            moveOut _person;
            unassignVehicle _person;
        };
        _lastMoveTime = time;
        continue;
    };

    private _distance = _person distance _leader;
    if (!isNull _leaderVehicle && {_distance < 15}) then {
        if (abs speed _leaderVehicle < 5) then {
            private _seats = (fullCrew [_leaderVehicle, "", true]) select {
                isNull (_x select 0) && {toLower (_x select 1) isEqualTo "cargo" || {_x select 4}}
            };
            if (_seats isEqualTo []) then {
                if (time >= _nextSeatLine) then {
                    _nextSeatLine = time + 20;
                    [_person, "escort_no_seat"] spawn RPG_fnc_civilianSay;
                };
            } else {
                (_seats select 0) params ["", "_role", "_cargoIndex", "_turretPath"];
                if (toLower _role isEqualTo "cargo") then {
                    _person moveInCargo [_leaderVehicle, _cargoIndex];
                } else {
                    _person moveInTurret [_leaderVehicle, _turretPath];
                };
            };
        };
        _lastMoveTime = time;
        continue;
    };

    if (_distance > 5) then {_person doMove getPosATL _leader};

    // Arma's soldiers get stuck on walls and in houses. After a while he catches up behind his leader.
    if (_distance < 15 || {(_person distance2D _lastPosition) > 2}) then {
        _lastPosition = getPosATL _person;
        _lastMoveTime = time;
    };
    if (time - _lastMoveTime > 20) then {
        private _behind = (_leader getPos [10, getDir _leader + 180]) findEmptyPosition [0, 15, "C_man_1"];
        if (_behind isNotEqualTo []) then {_person setPosATL _behind};
        _lastMoveTime = time;
    };
};

if (_isSafe) then {
    [_person, "escort_done"] call RPG_fnc_civilianSay;
    [_giver, _questId] call RPG_fnc_finishCivilianQuest;
} else {
    if (!alive _person) then {
        [_giver, _questId, "escorted civilian died"] call RPG_fnc_failCivilianQuest;
    };
};
