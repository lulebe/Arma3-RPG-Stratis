if (!isServer) exitWith {false};

private _snapshot = [
    RPG_stateSchemaVersion,
    RPG_campaignProgress,
    [RPG_questStates] call RPG_fnc_mapToPairs,
    [RPG_questCheckpoints] call RPG_fnc_mapToPairs,
    [RPG_questSpawnSetStates] call RPG_fnc_mapToPairs,
    [RPG_characterStates] call RPG_fnc_mapToPairs,
    [RPG_taskRecords] call RPG_fnc_mapToPairs,
    [RPG_journalEntries] call RPG_fnc_mapToPairs,
    [RPG_factionReputation] call RPG_fnc_mapToPairs,
    [RPG_worldEntityStates] call RPG_fnc_mapToPairs,
    [RPG_transactionIds] call RPG_fnc_mapToPairs,
    [RPG_questParticipants] call RPG_fnc_mapToPairs
];

private _previous = missionProfileNamespace getVariable ["RPG_campaignSnapshot", []];
if !(_previous isEqualTo []) then {
    missionProfileNamespace setVariable ["RPG_campaignSnapshotPrevious", _previous];
};
missionProfileNamespace setVariable ["RPG_campaignSnapshot", _snapshot];
saveMissionProfileNamespace;

diag_log format ["[RPG] Saved campaign state (schema %1).", RPG_stateSchemaVersion];
true
