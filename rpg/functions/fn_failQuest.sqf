params [["_questId", "", [""]]];

if (!isServer) exitWith {
    [false, "Quests can only be failed on the server."]
};

if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, format ["Quest '%1' is not active.", _questId]]
};

[_questId] call RPG_fnc_cleanupQuest;
RPG_questCheckpoints deleteAt _questId;
RPG_questParticipants set [_questId, []];
RPG_questStates set [_questId, "failed"];
[] call RPG_fnc_refreshQuestOfferMarkers;
diag_log format ["[RPG] Failed quest '%1'.", _questId];
[] call RPG_fnc_markCampaignDirty;

[true, format ["Quest '%1' failed. Reload a savegame to retry.", _questId]]
