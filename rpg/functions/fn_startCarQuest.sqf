// Server, scheduled: sets up "Bring My Car Home". The car stands beside a road and must be parked near the
// giver. A wrecked car fails the quest, a badly damaged one halves the money.
// Returns "" or the voice line ID of a failure.
params ["_giver", "_questId"];

RPG_civilianCarDistance params ["_minimumDistance", "_maximumDistance"];
private _class = selectRandom RPG_civilianCarClasses;
private _roads = ((_giver nearRoads _maximumDistance) select {
    (_x distance2D _giver) >= _minimumDistance && {(roadsConnectedTo _x) isNotEqualTo []}
}) call BIS_fnc_arrayShuffle;
private _position = [];
private _direction = 0;
{
    _direction = _x getDir ((roadsConnectedTo _x) select 0);
    private _candidate = (_x getPos [6, _direction + 90]) findEmptyPosition [0, 10, _class];
    if (
        _candidate isNotEqualTo [] &&
        {[_candidate] call RPG_fnc_isCivilianQuestSpot} &&
        {(surfaceNormal _candidate) select 2 > 0.95}
    ) exitWith {_position = _candidate};
} forEach (_roads select [0, 40]);
if (_position isEqualTo []) exitWith {"fail_location"};

private _car = createVehicle [_class, _position, [], 0, "NONE"];
_car setDir _direction;
_car setFuel 0.5;
private _carName = getText (configOf _car >> "displayName");
[_questId, format ["Find the %1 beside the road.", _carName], _position] call RPG_fnc_setCivilianQuestTask;

[_giver, _questId, _car, _carName] spawn {
    params ["_giver", "_questId", "_car", "_carName"];
    private _hadDriver = false;
    private _isParked = false;
    while {!_isParked && {alive _car} && {([_questId] call RPG_fnc_getQuestStatus) isEqualTo "active"}} do {
        sleep 1;
        private _hasDriver = isPlayer driver _car;
        _isParked = (crew _car) isEqualTo [] &&
            {abs speed _car < 1} &&
            {(_car distance2D _giver) <= RPG_civilianCarParkDistance};
        if (!_isParked && {_hasDriver isNotEqualTo _hadDriver}) then {
            _hadDriver = _hasDriver;
            if (_hasDriver) then {
                [
                    _questId,
                    format ["Bring the %1 home without a crash. Park it next to its owner and get out.", _carName],
                    getPosATL _giver
                ] call RPG_fnc_setCivilianQuestTask;
            } else {
                [_questId, format ["Get back into the %1.", _carName], getPosATL _car] call RPG_fnc_setCivilianQuestTask;
            };
        };
    };
    if (_isParked) then {
        // The worst part counts: a flat tyre or a broken window is enough.
        private _isDamaged = (selectMax ((getAllHitPointsDamage _car) select 2)) >= 0.5;
        if (_isDamaged) then {
            private _money = (RPG_civilianQuestRewards get "car") select 1;
            [_giver, _questId, objNull, _money / 2] call RPG_fnc_finishCivilianQuest;
        } else {
            [_giver, _questId] call RPG_fnc_finishCivilianQuest;
        };
        [_giver, ["car_done", "car_damaged"] select _isDamaged] call RPG_fnc_civilianSay;
    } else {
        if (!alive _car) then {
            [_giver, _questId, "car destroyed"] call RPG_fnc_failCivilianQuest;
        };
    };

    // The car is not one of the quest's objects, because a player may sit in it when the quest ends.
    waitUntil {
        sleep 10;
        ((crew _car) findIf {isPlayer _x}) < 0 && {(allPlayers findIf {(_x distance2D _car) < 300}) < 0}
    };
    deleteVehicle _car;
};
""
