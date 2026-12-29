// Converts a character record hashmap to a serializable named-field array.
params [["_record", createHashMapFromArray []]];
[
    ["xp", [_record, "xp", 0] call RPG_fnc_characterRecordGet],
    ["level", [_record, "level", 1] call RPG_fnc_characterRecordGet],
    ["skillPoints", [_record, "skillPoints", 0] call RPG_fnc_characterRecordGet],
    ["money", [_record, "money", 0] call RPG_fnc_characterRecordGet],
    ["skills", [_record, "skills", []] call RPG_fnc_characterRecordGet],
    ["gear", [_record, "gear", []] call RPG_fnc_characterRecordGet]
]
