// Server: fails a runtime civilian quest and returns the giver to ambient behavior.
params [["_giver", objNull], ["_questId", ""], ["_reason", "quest failed"]];

if (!isServer || {_questId isEqualTo ""}) exitWith {[false, "Invalid civilian quest failure."]};
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, format ["Civilian quest '%1' is not active.", _questId]]
};

private _taskId = format ["task:%1", _questId];
private _task = RPG_taskRecords getOrDefault [_taskId, []];
if (_task isNotEqualTo []) then {
    [_taskId, _task select 0, _task select 1, "failed", _task select 3, _task select 4, _task select 5] call RPG_fnc_setTask;
};

if (!isNull _giver) then {
    [_giver, _questId, "status"] call RPG_fnc_removeQuestDialogueTopic;
    [_giver, _questId, "bag-return"] call RPG_fnc_removeQuestDialogueTopic;
    [_giver, _questId, "cancel"] call RPG_fnc_removeQuestDialogueTopic;

    private _target = _giver getVariable ["RPG_civilianQuestTarget", objNull];
    if (!isNull _target) then {
        [_target, "civilianquest:bag"] call RPG_fnc_removeInteractionOption;
        [_target, "civilianquest:scout"] call RPG_fnc_removeInteractionOption;
        [_target, "civilianquest:message"] call RPG_fnc_removeDialogueTopic;
        [_target] call RPG_fnc_removeInteractionMarker;
    };
    _giver setVariable ["RPG_civilianQuestTarget", objNull];
    [_giver] call RPG_fnc_endCivilianPersistence;
    _giver setVariable ["RPG_civilianQuestActive", false];
    _giver setVariable ["RPG_civilianQuestActiveId", ""];
    _giver setVariable ["RPG_civilianQuestNextOffer", time + RPG_civilianQuestCooldownSeconds];
};

private _result = [_questId] call RPG_fnc_failQuest;
[] call RPG_fnc_markCampaignDirty;
diag_log format ["[RPG] Civilian quest '%1' failed: %2.", _questId, _reason];
_result
