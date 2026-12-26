// Client: rebuilds the item list of the open home terminal and keeps the selected item.
private _display = findDisplay 9500;
if (isNull _display) exitWith {};

private _terminal = uiNamespace getVariable ["RPG_homeTerminal", objNull];
private _type = _terminal getVariable ["RPG_homeTerminalType", ""];
private _categoryList = _display displayCtrl 9502;
private _categoryId = _categoryList lbData (lbCurSel _categoryList);
private _selected = uiNamespace getVariable ["RPG_homeTerminalItem", ""];

// One magazine can fit several weapons, so "ALL" lists each class once.
private _items = [];
{
    _x params ["_groupId", "", "_groupItems"];
    if (_categoryId isEqualTo "" || {_groupId isEqualTo _categoryId}) then {
        {
            private _className = _x select 0;
            if (_items findIf {(_x select 0) isEqualTo _className} < 0) then {_items pushBack _x};
        } forEach _groupItems;
    };
} forEach ([_type] call RPG_fnc_getHomeTerminalItems);
uiNamespace setVariable ["RPG_homeTerminalItems", _items];

private _money = [RPG_clientCharacterState, "money", 0] call RPG_fnc_characterRecordGet;
(_display displayCtrl 9508) ctrlSetText format ["CREDITS  ¤%1", _money];

private _itemList = _display displayCtrl 9503;
lbClear _itemList;
{
    _x params ["", "_name", "_picture", "_status"];
    private _row = _itemList lbAdd (if (_status isEqualTo "") then {_name} else {format ["%1  /  %2", _name, _status]});
    _itemList lbSetPicture [_row, _picture];
} forEach _items;

if (_items isEqualTo []) exitWith {
    _itemList lbAdd "Nothing unlocked yet. Buy unlocks from merchants.";
    [] call RPG_fnc_selectHomeTerminalItem;
};
_itemList lbSetCurSel ((_items findIf {(_x select 0) isEqualTo _selected}) max 0);
[] call RPG_fnc_selectHomeTerminalItem;
