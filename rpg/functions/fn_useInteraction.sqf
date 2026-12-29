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

_options = _options select [0, 10];
private _list = _display displayCtrl 9301;
{
    _x params ["_optionId", "_label"];
    private _icon = [
        "rpg\ui\images\interact_ca.paa", "rpg\ui\images\sleep_ca.paa"
    ] select ((_optionId find "sleep_") isEqualTo 0);
    private _index = _list lbAdd _label;
    _list lbSetData [_index, _optionId];
    _list lbSetPicture [_index, _icon];
    _list lbSetPictureColor [_index, [0.95, 0.68, 0.27, 1]];
    _list lbSetPictureColorSelected [_index, [0.95, 0.68, 0.27, 1]];
    (_display displayCtrl 9302) ctrlSetText _icon;
} forEach _options;
(_display displayCtrl 9300) ctrlSetText (_target getVariable ["RPG_interactionTitle", "Interact"]);
[_list, _display displayCtrl 9303, count _options] call RPG_fnc_fitOptionList;
_list lbSetCurSel -1;
