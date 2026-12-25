// Client: sends the selected cancelable quest to the server.
if (!hasInterface) exitWith {};

private _questId = missionNamespace getVariable ["RPG_selectedQuestId", ""];
if (_questId isEqualTo "") exitWith {};

[_questId] remoteExecCall ["RPG_fnc_cancelActiveQuest", 2];
