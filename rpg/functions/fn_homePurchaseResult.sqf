// Client: shows a home purchase result.
params [["_success", false], ["_message", ""]];

[
    ["HOME NOT BOUGHT", "HOME BOUGHT"] select _success,
    _message,
    "rpg\ui\images\home_ca.paa",
    [[0.92, 0.42, 0.34, 1], [0.52, 0.84, 0.5, 1]] select _success,
    ["", "TaskSucceeded"] select _success
] call RPG_fnc_showNotice;
