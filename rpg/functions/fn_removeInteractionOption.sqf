// Server: removes one interaction option from an object.
params [["_object", objNull, [objNull]], ["_optionId", "", [""]]];

if (!isServer || {isNull _object}) exitWith {};

_object setVariable [
    "RPG_interactions",
    (_object getVariable ["RPG_interactions", []]) select {(_x select 0) isNotEqualTo _optionId},
    true
];
(_object getVariable ["RPG_interactionHandlers", createHashMap]) deleteAt _optionId;
