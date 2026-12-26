// Client: shows the selected home terminal item.
private _display = findDisplay 9500;
if (isNull _display) exitWith {};

private _items = uiNamespace getVariable ["RPG_homeTerminalItems", []];
private _index = lbCurSel (_display displayCtrl 9503);
private _item = if (_index < 0) then {[]} else {_items param [_index, []]};
_item params [["_className", ""], ["_name", ""], ["_picture", ""], "", ["_details", ""], ["_enabled", false]];

uiNamespace setVariable ["RPG_homeTerminalItem", _className];
(_display displayCtrl 9509) ctrlSetText _name;
(_display displayCtrl 9504) ctrlSetText _picture;
(_display displayCtrl 9505) ctrlSetStructuredText parseText _details;
(_display displayCtrl 9506) ctrlEnable _enabled;
