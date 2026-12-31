// Client: fills a list of the merchant menu or a home terminal and selects a row.
//   _rows       : [[text, data, picture, picture colour, right text, right colour, text colour], ...]
//                 The last three are optional; [] as text colour keeps the normal one.
//   _selectedId : data of the row to select; the first row when it is not in the list.
params [["_list", controlNull], ["_rows", []], ["_emptyText", ""], ["_selectedId", ""]];

lbClear _list;
{
    _x params ["_text", "_data", "_picture", "_pictureColor", ["_rightText", ""], ["_rightColor", [1, 1, 1, 1]], ["_textColor", []]];
    // A long name must not run into the text on the right. The details show it in full.
    private _length = 38 - count _rightText;
    if (count _text > _length) then {_text = format ["%1...", _text select [0, _length - 2]]};
    private _row = _list lbAdd _text;
    _list lbSetData [_row, _data];
    _list lbSetPicture [_row, _picture];
    _list lbSetPictureColor [_row, _pictureColor];
    _list lbSetPictureColorSelected [_row, _pictureColor];
    if (_textColor isNotEqualTo []) then {
        _list lbSetColor [_row, _textColor];
        _list lbSetSelectColor [_row, _textColor];
    };
    if (_rightText isNotEqualTo "") then {
        _list lbSetTextRight [_row, _rightText + " "];
        _list lbSetColorRight [_row, _rightColor];
        _list lbSetSelectColorRight [_row, _rightColor];
    };
} forEach _rows;

if (_rows isEqualTo []) exitWith {_list lbAdd _emptyText};
_list lbSetCurSel ((_rows findIf {(_x select 1) isEqualTo _selectedId}) max 0);
