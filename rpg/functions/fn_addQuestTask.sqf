// Server: adds a task to an active quest, in the logbook and on the map of every player.
// Does nothing when the task already exists in any state, so init.sqf can call it at every start.
//   [_questId, "find", "Find the contact", "Search the village.", _destination, "search"]
//       call RPG_fnc_addQuestTask
//   _taskId      : unique within the quest.
//   _destination : position, object, map marker name, or [] for no map marker.
//   _type        : optional icon, a class of CfgTaskTypes such as "move", "meet" or "attack".
params [["_questId", ""], ["_taskId", ""], ["_title", ""], ["_description", ""], ["_destination", []], ["_type", "default"]];

if (!isServer) exitWith {[false, "Tasks can only be changed by the server."]};
if (_taskId isEqualTo "") exitWith {[false, "A task ID is required."]};
if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "active") exitWith {
    diag_log format ["[RPG] Cannot add task '%1': quest '%2' is not active.", _taskId, _questId];
    [false, "The quest is not active."]
};

private _key = format ["task:%1:%2", _questId, _taskId];
if (_key in RPG_taskRecords) exitWith {[true, _key]};

[
    _key, _title, _description, "assigned",
    [_destination] call RPG_fnc_getTaskDestination,
    "campaign", "", _type
] call RPG_fnc_setTask
