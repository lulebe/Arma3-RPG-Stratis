// Converts snapshot character pairs back into in-memory record hashmaps.
params [["_pairs", [], [[]]]];

private _characterStates = createHashMap;
{
    _x params ["_characterId", "_data"];
    _characterStates set [_characterId, [_data] call RPG_fnc_characterRecordFromArray];
} forEach _pairs;
_characterStates
