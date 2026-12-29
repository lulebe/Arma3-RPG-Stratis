// Client: shows the sender the result of a money transfer, on the Hub's Money page or as a notice.
params [["_success", false], ["_message", ""]];

if (!hasInterface) exitWith {};

private _display = uiNamespace getVariable ["RPG_display", displayNull];
if (isNull _display) exitWith {
    ["MONEY", _message, "rpg\ui\images\page_money_ca.paa", [0.98, 0.78, 0.38, 1]] call RPG_fnc_showNotice;
};

private _line = text _message;
_line setAttributes ["color", ["#F28C6A", "#B5E07A"] select _success];
(_display displayCtrl 8743) ctrlSetStructuredText _line;
