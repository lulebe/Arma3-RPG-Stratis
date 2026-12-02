// Reads one named field from a character record hashmap.
params [
    ["_record", createHashMapFromArray []],
    ["_field", ""],
    ["_default", nil]
];

if (_field isEqualTo "") exitWith {_default};
_record getOrDefault [_field, _default]
