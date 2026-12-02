// Server: finds [position, direction] outside a house, preferably near a road,
// and outside the player distance band. Returns [] on failure.
params [["_players", [], [[]]]];

if (_players isEqualTo []) exitWith { [] };

private _anchor = selectRandom _players;
private _center = getPosATL _anchor;
private _houses = nearestTerrainObjects [
    _center, ["BUILDING", "HOUSE"], RPG_civilianSpawnMaxDistance, false, true
];
_houses = _houses select {
    (_x distance2D _center) >= RPG_civilianSpawnMinDistance
};
if (_houses isEqualTo []) exitWith { [] };

private _result = [];
for "_i" from 1 to 12 do {
    private _house = selectRandom _houses;
    private _housePos = getPosATL _house;
    private _candidate = [];

    private _roads = (getPosATL _house) nearRoads 60;
    if (_roads isNotEqualTo []) then {
        private _road = _roads select 0;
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
                {!isOnRoad _candidateTry}
            ) exitWith {_candidate = _candidateTry};
        };
    };

    if (_candidate isEqualTo []) then {
        private _candidateBase = _housePos getPos [random [5, 8, 12], random 360];
        _candidate = _candidateBase findEmptyPosition [0, 8, "C_man_1"];
    };

    private _outsideHouse = false;
    if (_candidate isNotEqualTo []) then {
        private _bbr = boundingBoxReal _house;
        if (_bbr isEqualType [] && {count _bbr >= 2}) then {
            private _local = _house worldToModel (ATLToASL _candidate);
            private _min = _bbr select 0;
            private _max = _bbr select 1;
            private _inside =
                (_local select 0) >= ((_min select 0) - 1) &&
                {(_local select 0) <= ((_max select 0) + 1)} &&
                {(_local select 1) >= ((_min select 1) - 1)} &&
                {(_local select 1) <= ((_max select 1) + 1)};
            _outsideHouse = !_inside;
        } else {
            _outsideHouse = (_house distance2D _candidate) >= 5;
        };
    };

    if (
        _candidate isNotEqualTo [] &&
        {_outsideHouse} &&
        {!surfaceIsWater _candidate} &&
        {
            (_players findIf {
                (_x distance2D _candidate) < RPG_civilianSpawnMinDistance
            }) < 0
        } &&
        {
            (RPG_civilians findIf {
                alive _x && {(_x distance2D _candidate) < 8}
            }) < 0
        }
    ) exitWith {
        _result = [_candidate, _candidate getDir _housePos];
    };
};
_result
