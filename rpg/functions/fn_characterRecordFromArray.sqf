// Converts a serializable named-field array to a character record hashmap.
params [["_data", [], [[]]]];

if (_data findIf {!(_x isEqualType [] && {count _x isEqualTo 2})} >= 0) exitWith {
    [] call RPG_fnc_characterRecordNew
};
createHashMapFromArray _data
