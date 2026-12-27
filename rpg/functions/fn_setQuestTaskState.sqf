// Server: changes the state of a quest task. Does not change the quest's own status.
//   [_questId, "find", "succeeded"] call RPG_fnc_setQuestTaskState
//   _state : "succeeded", "failed", "canceled", or "assigned" to open the task again.
params [["_questId", ""], ["_taskId", ""], ["_state", ""]];

if (!isServer) exitWith {[false, "Tasks can only be changed by the server."]};
private _key = format ["task:%1:%2", _questId, _taskId];
private _record = RPG_taskRecords getOrDefault [_key, []];
if (_record isEqualTo []) exitWith {
    diag_log format ["[RPG] Cannot set the state of unknown task '%1' of quest '%2'.", _taskId, _questId];
    [false, "The task does not exist."]
};

_record params ["_title", "_description", "", "_destination", "_scope", "_ownerId", ["_type", "default"]];
[_key, _title, _description, _state, _destination, _scope, _ownerId, _type] call RPG_fnc_setTask
