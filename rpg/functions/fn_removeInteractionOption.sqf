// Server: removes one interaction option from an object.
params [["_object", objNull, [objNull]], ["_optionId", "", [""]]];

if (!isServer || {isNull _object}) exitWith {};

_object setVariable [
    "RPG_interactions",
    (_object getVariable ["RPG_interactions", []]) select {(_x select 0) isNotEqualTo _optionId},
    true
];
(_object getVariable ["RPG_interactionHandlers", createHashMap]) deleteAt _optionId;
if ((_object getVariable ["RPG_interactions", []]) isEqualTo []) then {
    [_object] call RPG_fnc_removeInteractionMarker;
};

if (hasInterface) then {
    [_object] call RPG_fnc_refreshInteractionHoldAction;
};
[_object] remoteExecCall ["RPG_fnc_refreshInteractionHoldAction", 0];
[_object] remoteExecCall ["RPG_fnc_refreshInteractionHoldAction", 0, _object];
