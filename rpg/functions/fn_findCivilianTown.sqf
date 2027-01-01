// Server: finds a place for a person in another town, or in a smaller named place with a few houses.
// Returns [name of the town, position, direction], or [] if there is none.
params ["_civilian", "_minimumDistance"];

private _places = (nearestLocations [
    getPosATL _civilian, ["NameCityCapital", "NameCity", "NameVillage", "NameLocal"], worldSize * 1.5
]) select {
    private _place = locationPosition _x;
    (_place distance2D _civilian) >= _minimumDistance &&
    {text _x isNotEqualTo ""} &&
    // Many smaller places are military camps, which the no-spawn areas cover.
    {type _x isNotEqualTo "NameLocal" || {[_place] call RPG_fnc_isCivilianQuestSpot}} &&
    {count (nearestTerrainObjects [_place, ["BUILDING", "HOUSE"], RPG_civilianTownRadius, false, true]) >= 5}
};

private _result = [];
{
    private _spot = [locationPosition _x, RPG_civilianTownRadius, 0] call RPG_fnc_findCivilianQuestPosition;
    if (_spot isNotEqualTo []) exitWith {
        _result = [text _x, _spot select 0, _spot select 1];
    };
} forEach (_places call BIS_fnc_arrayShuffle);
_result
