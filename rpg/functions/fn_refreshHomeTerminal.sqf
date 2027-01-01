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
(_display displayCtrl 9508) ctrlSetText format ["%1 CR", _money toFixed 0];

private _rows = _items apply {
    _x params ["_className", "_name", "_picture", "_status", "", "_enabled", ["_untrained", false]];
    private _color = switch (true) do {
        case (_status in ["EQUIPPED", "ATTACHED"]): {[0.52, 0.84, 0.5, 1]};
        case _enabled: {[0.98, 0.78, 0.38, 1]};
        default {[0.92, 0.42, 0.34, 1]};
    };
    // A red lock and grey text: the player lacks the skill to use this. The details name the skill.
    if (_untrained) then {
        [_name, _className, "rpg\ui\images\lock_ca.paa", [0.92, 0.42, 0.34, 1], _status, _color, [0.52, 0.56, 0.53, 1]]
    } else {
        [_name, _className, _picture, [1, 1, 1, 1], _status, _color]
    }
};
[
    _display displayCtrl 9503, _rows, "Nothing unlocked yet", _selected
] call RPG_fnc_fillShopList;
[] call RPG_fnc_selectHomeTerminalItem;
