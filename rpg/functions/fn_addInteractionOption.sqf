// Server: adds (or replaces) an interaction option on an object. Players near
// the object see it through the interaction key. Works for NPCs, documents, props.
//   _optionId : unique per object.
//   _label    : text shown to the player.
//   _handler  : server code, called as [_object, _playerUnit, _args]; it runs
//               scheduled, so it may sleep.
//   _args     : anything; handed to the handler (e.g. a questId or document id).
// Options are not saved: re-add them from the quest's init.sqf at every start.
params [["_object", objNull], ["_optionId", ""], ["_label", ""], ["_handler", {}], ["_args", []], ["_distance", 0], ["_duration", 0]];

if (!isServer || {isNull _object} || {_optionId isEqualTo ""}) exitWith { false };
if (_distance <= 0) then {_distance = RPG_interactDistance};
if (_duration <= 0) then {_duration = RPG_interactHoldSeconds};

private _options = (_object getVariable ["RPG_interactions", []]) select {
    (_x select 0) isNotEqualTo _optionId
};
_options pushBack [_optionId, _label];
_object setVariable ["RPG_interactions", _options, true];

private _handlers = _object getVariable ["RPG_interactionHandlers", createHashMap];
_handlers set [_optionId, [_handler, _args]];
_object setVariable ["RPG_interactionHandlers", _handlers];
_object setVariable ["RPG_interactionDistance", _distance, true];
_object setVariable ["RPG_interactionDuration", _duration, true];
[_object] call RPG_fnc_createInteractionMarker;

[_object] remoteExecCall ["RPG_fnc_refreshInteractionHoldAction", 0, _object];
true
