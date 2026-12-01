// Client: sends the player's answer (or "__resync") to the server.
params [["_optionId", "", [""]]];

if (isServer) then {
    [_optionId, player] call RPG_fnc_dialogueChoose;
} else {
    [_optionId] remoteExecCall ["RPG_fnc_dialogueChoose", 2];
};
