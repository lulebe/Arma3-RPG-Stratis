// Server: finds [position, direction] close to one of the given houses, preferably beside a road.
// Skips no-spawn areas and spots that are too close to a player or in view. Returns [] on failure.
params [["_houses", []], ["_players", []]];

if (_houses isEqualTo [] || {_players isEqualTo []}) exitWith { [] };

private _result = [];
for "_i" from 1 to 12 do {
    private _house = selectRandom _houses;
    private _housePos = getPosATL _house;
    (boundingBoxReal _house) params ["_min", "_max"];
    private _halfSize = (((_max select 0) - (_min select 0)) max ((_max select 1) - (_min select 1))) / 2;
    private _maxHouseDistance = _halfSize + RPG_civilianBuildingDistance;
    private _candidate = [];

    private _roads = _housePos nearRoads _maxHouseDistance;
    if (_roads isNotEqualTo []) then {
        private _road = selectRandom _roads;
        private _roadPos = getPosATL _road;
        private _roadDirection = random 360;
        private _connected = roadsConnectedTo _road;
        if (_connected isNotEqualTo []) then {
            _roadDirection = _roadPos getDir (getPosATL (_connected select 0));
        };

        for "_side" from -1 to 1 step 2 do {
            private _candidateBase = _roadPos getPos [random [4, 6, 8], _roadDirection + (90 * _side)];
            private _candidateTry = _candidateBase findEmptyPosition [0, 6, "C_man_1"];
            if (
                _candidateTry isNotEqualTo [] &&
                {!isOnRoad _candidateTry} &&
                {(_house distance2D _candidateTry) <= _maxHouseDistance}
            ) exitWith {_candidate = _candidateTry};
        };
    };

    if (_candidate isEqualTo []) then {
        private _candidateBase = _housePos getPos [_halfSize + random [1, 3, 6], random 360];
        _candidate = _candidateBase findEmptyPosition [0, 8, "C_man_1"];
    };

    private _suitable = false;
    if (_candidate isNotEqualTo []) then {
        private _local = _house worldToModel (ATLToASL _candidate);
        private _inside =
            (_local select 0) >= ((_min select 0) - 1) &&
            {(_local select 0) <= ((_max select 0) + 1)} &&
            {(_local select 1) >= ((_min select 1) - 1)} &&
            {(_local select 1) <= ((_max select 1) + 1)};
        private _headPos = (ATLToASL _candidate) vectorAdd [0, 0, 1.5];

        _suitable =
            !_inside &&
            {(_house distance2D _candidate) <= _maxHouseDistance} &&
            {!surfaceIsWater _candidate} &&
            {(RPG_civilianNoSpawnMarkers findIf {_candidate inArea _x}) < 0} &&
            {(RPG_civilians findIf {alive _x && {(_x distance2D _candidate) < 8}}) < 0} &&
            {
                (_players findIf {
                    private _distance = _x distance2D _candidate;
                    _distance < RPG_civilianSpawnMinDistance ||
                    {
                        _distance < RPG_civilianSpawnHiddenDistance &&
                        {([vehicle _x, "VIEW"] checkVisibility [eyePos _x, _headPos]) > 0.1}
                    }
                }) < 0
            };
    };

    if (_suitable) exitWith {
        _result = [_candidate, _candidate getDir _housePos];
    };
};
_result
