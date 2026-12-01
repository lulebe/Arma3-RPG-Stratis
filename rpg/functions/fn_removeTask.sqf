params [["_taskId", "", [""]]];

if (!isServer) exitWith {[false, "Tasks can only be changed by the server."]};
if (_taskId isEqualTo "") exitWith {[false, "A task id is required."]};
if (isNil {RPG_taskRecords get _taskId}) exitWith {
    [false, format ["Task '%1' does not exist.", _taskId]]
};

RPG_taskRecords deleteAt _taskId;
[] call RPG_fnc_markCampaignDirty;
[true, _taskId]
