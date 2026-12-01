// Client: sends the chosen interaction option to the server.
params [["_target", objNull, [objNull]], ["_optionId", "", [""]]];

if (isNull _target || {_optionId isEqualTo ""}) exitWith {};

if (isServer) then {
    [_target, _optionId, player] call RPG_fnc_requestInteraction;
} else {
    [_target, _optionId] remoteExecCall ["RPG_fnc_requestInteraction", 2];
};
