// Server: finds a nearby building position for a runtime civilian quest.
// Returns [position, direction] or [] if no suitable position is available.
params [["_civilian", objNull], ["_radius", 250], ["_minimumDistance", 35]];

if (!isServer || {isNull _civilian}) exitWith {[]};

private _houses = nearestTerrainObjects [
    getPosATL _civilian,
    ["BUILDING", "HOUSE"],
    _radius,
    false,
    true
] select {
    (_x distance2D _civilian) >= _minimumDistance
};
if (_houses isEqualTo []) exitWith {[]};

private _players = allPlayers select {alive _x};
private _result = [];
for "_i" from 1 to 24 do {
    private _house = selectRandom _houses;
    private _housePos = getPosATL _house;
    private _candidateBase = _housePos getPos [random [5, 12, 20], random 360];
    private _candidate = _candidateBase findEmptyPosition [1, 12, "C_man_1"];

    private _outsideHouse = _candidate isNotEqualTo [] && {
        (_house distance2D _candidate) >= 5
    };
    if (
        _outsideHouse &&
        {!surfaceIsWater _candidate} &&
        {(RPG_civilianNoSpawnMarkers findIf {_candidate inArea _x}) < 0} &&
        {_candidate distance2D _civilian >= _minimumDistance} &&
        {(_players findIf {(_x distance2D _candidate) < 25}) < 0} &&
        {(RPG_civilians findIf {alive _x && {(_x distance2D _candidate) < 15}}) < 0}
    ) exitWith {
        _result = [_candidate, _candidate getDir _housePos];
    };
};
_result
