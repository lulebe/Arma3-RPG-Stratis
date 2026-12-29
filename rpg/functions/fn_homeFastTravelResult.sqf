// Client: opens/closes fast-travel feedback.
params [["_success", false], ["_message", ""]];

if (!_success) exitWith {
    // The map covers notices, but not the chat.
    systemChat _message;
};
["FAST TRAVEL", _message, "rpg\ui\images\home_ca.paa", [0.45, 0.72, 0.92, 1]] call RPG_fnc_showNotice;
[] spawn {openMap false};
