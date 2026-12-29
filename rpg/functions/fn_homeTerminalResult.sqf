// Client: shows a home terminal result and hands over a bought magazine.
params [["_message", ""], ["_magazine", ""], ["_close", false]];

if (_magazine isNotEqualTo "") then {
    [[[_magazine, 1]]] call RPG_fnc_stowInventory;
};

private _display = findDisplay 9500;
if (isNull _display || _close) exitWith {
    if (!isNull _display) then {closeDialog 0};
    ["HOME", _message, "rpg\ui\images\home_ca.paa", [0.45, 0.72, 0.92, 1]] call RPG_fnc_showNotice;
};
private _line = text _message;
_line setAttributes ["color", "#FAC761"];
(_display displayCtrl 9500) ctrlSetStructuredText composeText [_line];
[] call RPG_fnc_refreshHomeTerminal;
