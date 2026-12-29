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

(switch (_type) do {
    case "vehicles": {["VEHICLES", "SPAWN", "rpg\ui\images\item_car_ca.paa", "rpg\ui\images\banner_vehicles_co.paa"]};
    case "gear": {["GEAR", "EQUIP", "rpg\ui\images\item_backpack_ca.paa", "rpg\ui\images\banner_gear_co.paa"]};
    default {["AMMUNITION", "BUY 1", "rpg\ui\images\item_magazine_ca.paa", "rpg\ui\images\banner_ammo_co.paa"]};
}) params ["_title", "_button", "_icon", "_banner"];
(_display displayCtrl 9501) ctrlSetText format ["%1  /  %2", toUpper _homeName, _title];
(_display displayCtrl 9506) ctrlSetText _button;
(_display displayCtrl 9511) ctrlSetText _icon;
(_display displayCtrl 9000) ctrlSetText _banner;

private _amber = [0.95, 0.68, 0.27, 1];
private _rows = [["All", "", "rpg\ui\images\page_overview_ca.paa", _amber]];
{
    _x params ["_categoryId", "_label", "", "_categoryIcon"];
    _rows pushBack [_label, _categoryId, _categoryIcon, _amber];
} forEach ([_type] call RPG_fnc_getHomeTerminalItems);
[_display displayCtrl 9502, _rows] call RPG_fnc_fillShopList;
[] call RPG_fnc_refreshHomeTerminal;
