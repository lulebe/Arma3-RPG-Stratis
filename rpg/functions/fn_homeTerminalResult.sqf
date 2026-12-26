// Client: shows a home terminal result and hands over a bought magazine.
params [["_message", ""], ["_magazine", ""], ["_close", false]];

if (_magazine isNotEqualTo "") then {
    [[[_magazine, 1]]] call RPG_fnc_stowInventory;
};

private _display = findDisplay 9500;
if (isNull _display || _close) exitWith {
    if (!isNull _display) then {closeDialog 0};
    systemChat _message;
};
(_display displayCtrl 9510) ctrlSetText _message;
[] call RPG_fnc_refreshHomeTerminal;
