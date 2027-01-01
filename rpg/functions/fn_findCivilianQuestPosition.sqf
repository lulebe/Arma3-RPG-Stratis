// Server: finds a building position for a runtime civilian quest around a civilian or a position.
// Returns [position, direction] or [] if no suitable position is available.
params [["_centre", objNull], ["_radius", 250], ["_minimumDistance", 35]];

if (!isServer || {_centre isEqualTo objNull}) exitWith {[]};

private _houses = nearestTerrainObjects [
    _centre,
    ["BUILDING", "HOUSE"],
    _radius,
    false,
    true
] select {
    (_x distance2D _centre) >= _minimumDistance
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
        {[_candidate] call RPG_fnc_isCivilianQuestSpot} &&
        {_candidate distance2D _centre >= _minimumDistance} &&
        {(_players findIf {(_x distance2D _candidate) < 25}) < 0} &&
        {(RPG_civilians findIf {alive _x && {(_x distance2D _candidate) < 15}}) < 0}
    ) exitWith {
        _result = [_candidate, _candidate getDir _housePos];
    };
};
_result
