// Client: list selection in the interaction menu.
params ["_control", "_index"];
if (_index < 0) exitWith {};

private _target = uiNamespace getVariable ["RPG_interactMenuTarget", objNull];
private _optionId = _control lbData _index;
closeDialog 0;
if (!isNull _target && {_optionId isNotEqualTo ""}) then {
    [_target, _optionId] call RPG_fnc_triggerInteraction;
};
