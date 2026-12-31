if (!isServer) exitWith {};

RPG_questStates = createHashMap;
RPG_questSpawnSetStates = createHashMap;
RPG_savedSpawnSetStates = createHashMap;
RPG_runtimeQuestAssets = createHashMap;
RPG_questSetEnemies = createHashMap; // set key -> enemy units it spawned with
RPG_worldSetLosses = createHashMap; // set key -> Eden IDs that do not come back
RPG_keptQuestObjects = createHashMap; // set key -> [Eden ID, object] of each RPG_keepAfterQuest object
RPG_worldTriggers = createHashMap; // set key -> trigger that decides when the world layer appears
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
RPG_merchantUnlocks = createHashMap; // character ID -> classes that player has unlocked
RPG_metNpcs = []; // dialogue names of merchants and teachers that players have talked to
RPG_questDialogueSources = [];
RPG_civilianQuestSerial = 0;

RPG_campaignProgress = 0;
RPG_campaignSaveQueued = false;
call RPG_fnc_loadCampaignState;
RPG_questStatesLoaded = true;

// All quest code starts from this thread, so the order here is what quests rely on. It is documented under
// "Order of execution" in docs\quest-authoring.md.
[] spawn {
    call RPG_fnc_createNpcs;
    waitUntil {time > 0};
    [["completed", "failed", "canceled"]] call RPG_fnc_restoreKeptObjects;
    call RPG_fnc_runQuestInitScripts;
    call RPG_fnc_resumeActiveQuests; // layers, triggers and steps.sqf of running quests
    [["available", "active"]] call RPG_fnc_restoreKeptObjects;
    RPG_questsReady = true; // RPG_fnc_startQuest refuses until now
    enableDynamicSimulationSystem true;
    while {true} do {
        call RPG_fnc_updateWorldSets;
        call RPG_fnc_updateDynamicSimulation;
        call RPG_fnc_updateHunting;
        sleep RPG_worldTickSeconds;
    };
};

