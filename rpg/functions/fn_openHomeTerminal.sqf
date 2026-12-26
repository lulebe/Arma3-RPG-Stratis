// Client: opens the vehicle, gear or ammunition menu of a home terminal.
params [["_terminal", objNull]];

if (!hasInterface || {isNull _terminal}) exitWith {};

private _type = _terminal getVariable ["RPG_homeTerminalType", ""];
private _homeId = _terminal getVariable ["RPG_homeTerminalId", ""];
private _homeName = (RPG_clientHomes getOrDefault [_homeId, []]) param [1, "Home"];
uiNamespace setVariable ["RPG_homeTerminal", _terminal];
uiNamespace setVariable ["RPG_homeTerminalItem", ""];

closeDialog 0;
createDialog "RPG_HomeTerminal";
private _display = findDisplay 9500;
if (isNull _display) exitWith {};

private _title = switch (_type) do {
    case "vehicles": {"VEHICLES"};
    case "gear": {"GEAR"};
    default {"AMMUNITION"};
};
private _button = switch (_type) do {
    case "vehicles": {"SPAWN"};
    case "gear": {"EQUIP"};
    default {"BUY 1"};
};
(_display displayCtrl 9501) ctrlSetText format ["%1  /  %2", toUpper _homeName, _title];
(_display displayCtrl 9506) ctrlSetText _button;

private _categoryList = _display displayCtrl 9502;
private _row = _categoryList lbAdd "ALL";
_categoryList lbSetData [_row, ""];
{
    _x params ["_categoryId", "_label"];
    _row = _categoryList lbAdd _label;
    _categoryList lbSetData [_row, _categoryId];
} forEach ([_type] call RPG_fnc_getHomeTerminalItems);
_categoryList lbSetCurSel 0;
[] call RPG_fnc_refreshHomeTerminal;
