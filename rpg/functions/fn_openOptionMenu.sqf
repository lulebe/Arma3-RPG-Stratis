// Client: opens a menu with a list of options.
//   _title    : heading of the menu.
//   _options  : [[optionId, label, icon], ...]
//   _onChoice : code that runs with [optionId, _args] when the player picks one.
params [["_title", ""], ["_options", []], ["_onChoice", {}], ["_args", []]];

if (!hasInterface) exitWith {};
createDialog "RPG_InteractMenu";
private _display = findDisplay 8460;
if (isNull _display) exitWith {};
uiNamespace setVariable ["RPG_optionMenuChoice", [_onChoice, _args]];

private _list = _display displayCtrl 9301;
{
    _x params ["_optionId", "_label", "_icon"];
    private _index = _list lbAdd _label;
    _list lbSetData [_index, _optionId];
    _list lbSetPicture [_index, _icon];
    _list lbSetPictureColor [_index, [0.95, 0.68, 0.27, 1]];
    _list lbSetPictureColorSelected [_index, [0.95, 0.68, 0.27, 1]];
    (_display displayCtrl 9302) ctrlSetText _icon;
} forEach _options;
(_display displayCtrl 9300) ctrlSetText _title;
[_list, _display displayCtrl 9303, count _options] call RPG_fnc_fitOptionList;
_list lbSetCurSel -1;
