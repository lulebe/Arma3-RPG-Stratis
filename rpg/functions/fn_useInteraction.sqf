// Client: runs the completed hold-action interaction for a target.
params [["_target", objNull]];
if (isNull _target) exitWith {};

private _options = _target getVariable ["RPG_interactions", []];
if (_options isEqualTo []) exitWith {};

if (count _options == 1) exitWith {
    [_target, (_options select 0) select 0] call RPG_fnc_triggerInteraction;
};

[
    _target getVariable ["RPG_interactionTitle", "Interact"],
    (_options select [0, 10]) apply {
        _x params ["_optionId", "_label"];
        [_optionId, _label, [
            "rpg\ui\images\interact_ca.paa", "rpg\ui\images\sleep_ca.paa"
        ] select ((_optionId find "sleep_") isEqualTo 0)]
    },
    {
        params ["_optionId", "_target"];
        [_target, _optionId] call RPG_fnc_triggerInteraction;
    },
    _target
] call RPG_fnc_openOptionMenu;
