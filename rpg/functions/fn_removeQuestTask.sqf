// Server: deletes a quest task from every logbook without a notification.
//   [_questId, "find"] call RPG_fnc_removeQuestTask
params [["_questId", ""], ["_taskId", ""]];

[format ["task:%1:%2", _questId, _taskId]] call RPG_fnc_removeTask
