// Client: replaces the hold action attached to one interaction target.
params ["_object"];

if (!hasInterface || {isNull _object}) exitWith {};

private _holdActionId = _object getVariable ["RPG_interactionHoldActionId", -1];
if (_holdActionId >= 0) then {
    [_object, _holdActionId] call BIS_fnc_holdActionRemove;
    _object setVariable ["RPG_interactionHoldActionId", -1];
};

private _options = _object getVariable ["RPG_interactions", []];
if (_options isEqualTo []) exitWith {};

private _title = if (count _options == 1) then {
    (_options select 0) select 1
} else {
    "Interact"
};
private _icon = "a3\ui_f\data\igui\cfg\holdactions\holdaction_connect_ca.paa";

_holdActionId = [
    _object,
    _title,
    _icon,
    _icon,
    "true",
    "true",
    {},
    {},
    {
        params ["_target", "_caller", "_actionId", "_arguments"];
        [_target] call RPG_fnc_useInteraction;
    },
    {},
    [],
    0.15,
    1000,
    false,
    false,
    true,
    2.5,
    "",
    ""
] call BIS_fnc_holdActionAdd;

_object setVariable ["RPG_interactionHoldActionId", _holdActionId];
