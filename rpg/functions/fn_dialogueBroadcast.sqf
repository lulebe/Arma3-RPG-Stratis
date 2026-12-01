// Server: sends a dialogue UI event to every client (including this machine).
params [["_event", "", [""]], ["_data", []]];

[_event, _data] remoteExecCall ["RPG_fnc_dialogueClientEvent", 0];
