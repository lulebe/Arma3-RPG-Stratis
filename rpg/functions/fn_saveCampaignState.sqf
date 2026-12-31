if (!isServer) exitWith {false};

// Only the Eden IDs are saved. An object is null until RPG_fnc_restoreKeptObjects has run.
private _keptObjectIds = (keys RPG_keptQuestObjects) apply {
    private _kept = (RPG_keptQuestObjects get _x) select {
        private _object = _x select 1;
        isNull _object || {damage _object < 1}
    };
    [_x, _kept apply {_x select 0}]
};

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
    [RPG_ownedHomes] call RPG_fnc_mapToPairs,
    _keptObjectIds,
    +RPG_metNpcs
];

missionProfileNamespace setVariable ["RPG_campaignSnapshot", _snapshot];
saveMissionProfileNamespace;

diag_log format ["[RPG] Saved campaign state (schema %1).", RPG_stateSchemaVersion];
true
