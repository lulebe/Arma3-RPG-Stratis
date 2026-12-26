params [["_questId", ""]];

if (!isServer) exitWith {
    [false, "Quests can only be failed on the server."]
};

if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, format ["Quest '%1' is not active.", _questId]]
};

[_questId] call RPG_fnc_cleanupQuest;
RPG_questCheckpoints deleteAt _questId;
RPG_questParticipants set [_questId, []];
if ((_questId find "civilian_") isEqualTo 0) then {
    RPG_questStates deleteAt _questId;
} else {
    RPG_questStates set [_questId, "failed"];
};
RPG_completedQuestIds deleteAt _questId;

private _taskIdPrefix = format ["task:%1", _questId];
{
    if ((_x find _taskIdPrefix) isEqualTo 0) then {
        RPG_taskRecords deleteAt _x;
    };
} forEach (keys RPG_taskRecords);

if ((_questId find "civilian_") isEqualTo 0) then {
    private _runtimeDefinitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
    if (_runtimeDefinitionIndex >= 0) then {
        RPG_questDefinitions deleteAt _runtimeDefinitionIndex;
    };
};
diag_log format ["[RPG] Failed quest '%1'.", _questId];
[] call RPG_fnc_markCampaignDirty;

[true, format ["Quest '%1' failed. Reload a savegame to retry.", _questId]]
