// Client: the player picks the answer at _index (default: the highlighted row)
// in the dialogue window. Disabled rows are ignored.
params [["_index", -1, [0]]];

private _display = findDisplay 8470;
if (isNull _display) exitWith {};
private _list = _display displayCtrl 9403;
if (_index < 0) then {
    _index = lbCurSel _list;
};
if (_index < 0 || {_index >= lbSize _list} || {(_list lbValue _index) isEqualTo 0}) exitWith {};

private _optionId = _list lbData _index;
lbClear _list;
[_optionId] call RPG_fnc_dialogueSendChoice;
