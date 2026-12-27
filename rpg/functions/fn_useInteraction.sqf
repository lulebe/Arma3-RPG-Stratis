// Client: runs the completed hold-action interaction for a target.
params [["_target", objNull]];
if (isNull _target) exitWith {};

private _options = _target getVariable ["RPG_interactions", []];
if (_options isEqualTo []) exitWith {};

if (count _options == 1) exitWith {
    [_target, (_options select 0) select 0] call RPG_fnc_triggerInteraction;
};

uiNamespace setVariable ["RPG_interactMenuTarget", _target];
createDialog "RPG_InteractMenu";
private _display = findDisplay 8460;
if (isNull _display) exitWith {};

private _list = _display displayCtrl 9301;
{
    _x params ["_optionId", "_label"];
    private _index = _list lbAdd _label;
    _list lbSetData [_index, _optionId];
} forEach (_options select [0, 10]);

private _rows = count (_options select [0, 10]);
private _top = safezoneY + safezoneH * 0.36;
private _titleHeight = safezoneH * 0.045;
private _listHeight = (_rows * 0.055) min 0.55;
private _width = safezoneW * 0.22;
private _left = safezoneX + safezoneW * 0.5 - _width / 2;

private _title = _display displayCtrl 9300;
_title ctrlSetText (_target getVariable ["RPG_interactionTitle", "Interact"]);
_title ctrlSetPosition [_left, _top, _width, _titleHeight];
_title ctrlCommit 0;
_list ctrlSetPosition [_left, _top + _titleHeight, _width, _listHeight];
_list ctrlCommit 0;
_list lbSetCurSel -1;
