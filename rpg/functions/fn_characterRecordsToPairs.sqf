// Converts the in-memory character-state hashmap to serializable snapshot pairs.
params [["_characterStates", createHashMapFromArray []]];

private _pairs = [];
{
    private _characterId = _x;
    private _record = _characterStates get _characterId;
    _pairs pushBack [_characterId, [_record] call RPG_fnc_characterRecordToArray];
} forEach (keys _characterStates);
_pairs
