if (!isServer) exitWith {false};

private _snapshot = [
    RPG_stateSchemaVersion,
    RPG_campaignProgress,
    [RPG_questStates] call RPG_fnc_mapToPairs,
    [RPG_questCheckpoints] call RPG_fnc_mapToPairs,
    [RPG_questSpawnSetStates] call RPG_fnc_mapToPairs,
    [RPG_characterStates] call RPG_fnc_characterRecordsToPairs,
    [RPG_taskRecords] call RPG_fnc_mapToPairs,
    [RPG_journalEntries] call RPG_fnc_mapToPairs,
    [RPG_factionReputation] call RPG_fnc_mapToPairs,
    [RPG_questParticipants] call RPG_fnc_mapToPairs,
    [RPG_completedQuestIds] call RPG_fnc_mapToPairs,
    [RPG_merchantUnlocks] call RPG_fnc_mapToPairs,
    [RPG_homes] call RPG_fnc_mapToPairs,
    [RPG_ownedHomes] call RPG_fnc_mapToPairs
];

missionProfileNamespace setVariable ["RPG_campaignSnapshot", _snapshot];
saveMissionProfileNamespace;

diag_log format ["[RPG] Saved campaign state (schema %1).", RPG_stateSchemaVersion];
true
