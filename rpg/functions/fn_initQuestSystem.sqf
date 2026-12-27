if (!isServer) exitWith {};

RPG_questStates = createHashMap;
RPG_questSpawnSetStates = createHashMap;
RPG_savedSpawnSetStates = createHashMap;
RPG_runtimeQuestAssets = createHashMap;
RPG_questStepThreads = createHashMap;
RPG_questCheckpoints = createHashMap;
RPG_questParticipants = createHashMap;
RPG_characterStates = createHashMap;
RPG_taskRecords = createHashMap;
RPG_journalEntries = createHashMap;
RPG_factionReputation = createHashMap;
RPG_completedQuestIds = createHashMap;
RPG_homes = createHashMap;
RPG_ownedHomes = createHashMap;
RPG_homeLogicObjects = createHashMap;
RPG_homeTerminals = [];
RPG_merchantUnlocks = createHashMap;
RPG_questDialogueSources = [];
RPG_civilianQuestSerial = 0;

RPG_campaignProgress = 0;
RPG_campaignSaveQueued = false;
call RPG_fnc_loadCampaignState;
RPG_questStatesLoaded = true;

[] spawn {
    waitUntil {time > 0};
    call RPG_fnc_resumeActiveQuests;
    call RPG_fnc_runQuestInitScripts;
};

