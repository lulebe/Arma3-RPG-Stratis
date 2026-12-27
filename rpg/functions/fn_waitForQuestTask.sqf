// Server, scheduled: waits until a quest task is no longer open. Returns its state:
// "succeeded", "failed" or "canceled" ("" when there is no such task).
//   [_questId, "find"] call RPG_fnc_waitForQuestTask;
params [["_questId", ""], ["_taskId", ""]];

if (!isServer || {!canSuspend}) exitWith {
    diag_log format ["[RPG] waitForQuestTask '%1:%2' must run in scheduled server code.", _questId, _taskId];
    ""
};

waitUntil {
    sleep 0.5;
    ([_questId, _taskId] call RPG_fnc_getQuestTaskState) isNotEqualTo "assigned"
};
[_questId, _taskId] call RPG_fnc_getQuestTaskState
