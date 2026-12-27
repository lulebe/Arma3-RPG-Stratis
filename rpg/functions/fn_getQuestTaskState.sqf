// Server: returns "assigned", "succeeded", "failed" or "canceled", or "" when there is no such task.
//   [_questId, "find"] call RPG_fnc_getQuestTaskState
params [["_questId", ""], ["_taskId", ""]];

(RPG_taskRecords getOrDefault [format ["task:%1:%2", _questId, _taskId], []]) param [2, ""]
