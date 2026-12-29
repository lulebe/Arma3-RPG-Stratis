// Client: fills a list of the Campaign Hub and selects a row. Returns the selected row, or -1.
//   _rows         : [[text, record ID, icon, icon colour], ...]
//   _selectedId   : record ID of the row to select. Leave it out to select nothing.
//   _selectFirst  : selects the first row when that record is not in the list.
params [["_idc", -1], ["_rows", []], ["_emptyText", ""], "_selectedId", ["_selectFirst", true]];

private _list = (uiNamespace getVariable ["RPG_display", displayNull]) displayCtrl _idc;
if (isNull _list) exitWith {-1};

lbClear _list;
{
    _x params ["_text", "_recordId", "_icon", "_color"];
    private _row = _list lbAdd _text;
    _list lbSetData [_row, _recordId];
    _list lbSetPicture [_row, _icon];
    _list lbSetPictureColor [_row, _color];
    _list lbSetPictureColorSelected [_row, _color];
} forEach _rows;
if (_rows isEqualTo []) exitWith {
    _list lbAdd _emptyText;
    -1
};
if (isNil "_selectedId") exitWith {-1};

private _selectedRow = _rows findIf {(_x select 1) isEqualTo _selectedId};
if (_selectedRow < 0 && _selectFirst) then {_selectedRow = 0};
if (_selectedRow >= 0) then {_list lbSetCurSel _selectedRow};
_selectedRow
