// Updates one named field in a character record hashmap and returns the record.
params [
    ["_record", createHashMapFromArray []],
    ["_field", ""],
    ["_value", nil]
];

if (_field isNotEqualTo "") then {_record set [_field, _value]};
_record
