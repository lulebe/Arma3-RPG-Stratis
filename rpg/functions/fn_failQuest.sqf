params [["_questId", ""]];

if (!isServer) exitWith {
    [false, "Quests can only be failed on the server."]
};

if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, format ["Quest '%1' is not active.", _questId]]
};

private _name = (RPG_questDefinitions select (RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId})) select 1;
[_questId] call RPG_fnc_stopQuestSteps;
[_questId] call RPG_fnc_cleanupEndedQuest;
[_questId] call RPG_fnc_removeQuestTopics;
RPG_questCheckpoints deleteAt _questId;
RPG_questParticipants set [_questId, []];
if ((_questId find "civilian_") isEqualTo 0) then {
    RPG_questStates deleteAt _questId;
} else {
    RPG_questStates set [_questId, "failed"];
};
RPG_completedQuestIds deleteAt _questId;

[_questId, "failed"] call RPG_fnc_closeQuestTasks;

if ((_questId find "civilian_") isEqualTo 0) then {
    private _runtimeDefinitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
    if (_runtimeDefinitionIndex >= 0) then {
        RPG_questDefinitions deleteAt _runtimeDefinitionIndex;
    };
};
diag_log format ["[RPG] Failed quest '%1'.", _questId];
[] call RPG_fnc_markCampaignDirty;
[_questId, "failed", _name] call RPG_fnc_announceQuest;

[true, format ["Quest '%1' failed. Reload a savegame to retry.", _questId]]
