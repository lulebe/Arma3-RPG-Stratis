// Client: shows the selected home terminal item.
private _display = findDisplay 9500;
if (isNull _display) exitWith {};

private _items = uiNamespace getVariable ["RPG_homeTerminalItems", []];
private _index = lbCurSel (_display displayCtrl 9503);
private _item = if (_index < 0) then {[]} else {_items param [_index, []]};
_item params [
    ["_className", ""], ["_name", ""], ["_picture", ""], "",
    ["_details", "Unlock things at a merchant to use them here."], ["_enabled", false]
];

// The result of the last action stays until another item is selected.
if ((uiNamespace getVariable ["RPG_homeTerminalItem", ""]) isNotEqualTo _className) then {
    (_display displayCtrl 9500) ctrlSetStructuredText text "";
};
uiNamespace setVariable ["RPG_homeTerminalItem", _className];

private _terminal = uiNamespace getVariable ["RPG_homeTerminal", objNull];
if ((_terminal getVariable ["RPG_homeTerminalType", ""]) isEqualTo "vehicles") then {
    private _preview = getText (configFile >> "CfgVehicles" >> _className >> "editorPreview");
    if (_preview isNotEqualTo "") then {_picture = _preview};
};
(_display displayCtrl 9504) ctrlSetText _picture;
private _nameText = text _name;
_nameText setAttributes ["font", "RobotoCondensedBold", "color", "#FAF5D4"];
(_display displayCtrl 9509) ctrlSetStructuredText composeText [_nameText];
(_display displayCtrl 9505) ctrlSetStructuredText parseText _details;
(_display displayCtrl 9506) ctrlEnable _enabled;
