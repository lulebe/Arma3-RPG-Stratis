// Server, internal: writes one task record and syncs it. Quests use RPG_fnc_addQuestTask,
// updateQuestTask and setQuestTaskState instead.
params [["_taskId", ""], ["_title", ""], ["_description", ""], ["_state", "assigned"], ["_destination", []], ["_scope", "campaign"], ["_ownerId", ""], ["_type", "default"]];

if (!isServer) exitWith {[false, "Tasks can only be changed by the server."]};
if (_taskId isEqualTo "" || {_title isEqualTo ""}) exitWith {
    [false, "A task id and title are required."]
};
if !(_state in ["assigned", "succeeded", "failed", "canceled"]) exitWith {
    [false, format ["Invalid task state '%1'.", _state]]
};
if !(_scope in ["campaign", "character"]) exitWith {
    [false, format ["Invalid task scope '%1'.", _scope]]
};
if (_scope isEqualTo "character" && {_ownerId isEqualTo ""}) exitWith {
    [false, "Character-scoped tasks require an owner id."]
};

RPG_taskRecords set [_taskId, [_title, _description, _state, _destination, _scope, _ownerId, _type]];
[] call RPG_fnc_markCampaignDirty;
[true, _taskId]
