// Server: cancels an active runtime civilian quest before or during setup.
params [["_giver", objNull], ["_questId", ""], ["_reason", "canceled"]];

if (!isServer || {_questId isEqualTo ""}) exitWith {[false, "Invalid civilian quest cancellation."]};

private _state = RPG_questStates getOrDefault [_questId, "available"];
if (_state isNotEqualTo "active") exitWith {
    [false, format ["Civilian quest '%1' is not active.", _questId]]
};

private _taskId = format ["task:%1", _questId];
private _task = RPG_taskRecords getOrDefault [_taskId, []];
if (_task isNotEqualTo []) then {
    [_taskId] call RPG_fnc_removeTask;
};

if (!isNull _giver) then {
    [_giver, _questId, "status"] call RPG_fnc_removeQuestDialogueTopic;
    [_giver, _questId, "bag-return"] call RPG_fnc_removeQuestDialogueTopic;
    [_giver, _questId, "cancel"] call RPG_fnc_removeQuestDialogueTopic;
    [_giver] call RPG_fnc_endCivilianPersistence;
    _giver setVariable ["RPG_civilianQuestActive", false];
    _giver setVariable ["RPG_civilianQuestActiveId", ""];
};

private _target = objNull;
if (!isNull _giver) then {
    _target = _giver getVariable ["RPG_civilianQuestTarget", objNull];
};
if (!isNull _target) then {
    [_target, "civilianquest:bag"] call RPG_fnc_removeInteractionOption;
    [_target, "civilianquest:scout"] call RPG_fnc_removeInteractionOption;
    [_target, "civilianquest:message"] call RPG_fnc_removeDialogueTopic;
    [_target] call RPG_fnc_removeInteractionMarker;
};
if (!isNull _giver) then {
    _giver setVariable ["RPG_civilianQuestTarget", objNull];
};

RPG_questCheckpoints deleteAt _questId;
RPG_questParticipants set [_questId, []];
RPG_questStates deleteAt _questId;
RPG_completedQuestIds deleteAt _questId;
private _runtimeDefinitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_runtimeDefinitionIndex >= 0) then {
    RPG_questDefinitions deleteAt _runtimeDefinitionIndex;
};
[_questId] call RPG_fnc_cleanupQuest;
[] call RPG_fnc_markCampaignDirty;
[true, _reason]
