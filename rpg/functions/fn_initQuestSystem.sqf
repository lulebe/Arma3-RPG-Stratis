if (!isServer) exitWith {};

RPG_questStates = createHashMap;
RPG_questSpawnSetStates = createHashMap;
RPG_savedSpawnSetStates = createHashMap;
RPG_runtimeQuestAssets = createHashMap;
RPG_questCheckpoints = createHashMap;
RPG_questParticipants = createHashMap;
RPG_characterStates = createHashMap;
RPG_taskRecords = createHashMap;
RPG_journalEntries = createHashMap;
RPG_factionReputation = createHashMap;
RPG_worldEntityStates = createHashMap;
RPG_transactionIds = createHashMap;
RPG_questDialogueSources = [];
{
    _x params ["_questId"];
    RPG_questStates set [_questId, "available"];
} forEach RPG_questDefinitions;

RPG_campaignProgress = 0;
RPG_campaignSaveQueued = false;
call RPG_fnc_loadCampaignState;

[] spawn {
    waitUntil {time > 0};
    call RPG_fnc_resumeActiveQuests;
    call RPG_fnc_runQuestInitScripts;
};

[] spawn {
    while {isServer} do {
        sleep 1;
        [] call RPG_fnc_refreshQuestOfferMarkers;
    };
};
