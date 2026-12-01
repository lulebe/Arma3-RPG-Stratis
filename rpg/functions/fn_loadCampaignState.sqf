if (!isServer) exitWith {false};

private _snapshot = missionProfileNamespace getVariable ["RPG_campaignSnapshot", []];
if (_snapshot isEqualTo []) exitWith {true};

if !(_snapshot isEqualType [] && {count _snapshot isEqualTo 12}) exitWith {
    diag_log "[RPG] Saved campaign data has an invalid shape; starting with fresh state.";
    false
};

if ((_snapshot select 0) isNotEqualTo RPG_stateSchemaVersion) exitWith {
    diag_log format [
        "[RPG] Saved campaign schema %1 is not supported (current %2); starting with fresh state.",
        _snapshot select 0,
        RPG_stateSchemaVersion
    ];
    false
};

if !((_snapshot select 1) isEqualType 0) exitWith {
    diag_log "[RPG] Saved campaign progress is invalid; starting with fresh state.";
    false
};

private _pairSets = _snapshot select [2, 10];
private _invalidPairSet = _pairSets findIf {
    !(_x isEqualType [] && {
        (_x findIf {
            !(_x isEqualType [] && {count _x isEqualTo 2} && {(_x select 0) isEqualType ""})
        }) < 0
    })
};
if (_invalidPairSet >= 0) exitWith {
    diag_log format ["[RPG] Saved campaign map %1 is invalid; starting with fresh state.", _invalidPairSet + 2];
    false
};

RPG_campaignProgress = _snapshot select 1;
RPG_questStates = createHashMapFromArray (_snapshot select 2);
{
    private _questId = _x select 0;
    if ((RPG_questStates getOrDefault [_questId, "___missing___"]) isEqualTo "___missing___") then {
        RPG_questStates set [_questId, "available"];
    };
} forEach RPG_questDefinitions;

RPG_questCheckpoints = createHashMapFromArray (_snapshot select 3);
RPG_savedSpawnSetStates = createHashMapFromArray (_snapshot select 4);
RPG_questSpawnSetStates = createHashMap;
RPG_characterStates = createHashMapFromArray (_snapshot select 5);
RPG_taskRecords = createHashMapFromArray (_snapshot select 6);
RPG_journalEntries = createHashMapFromArray (_snapshot select 7);
RPG_factionReputation = createHashMapFromArray (_snapshot select 8);
RPG_worldEntityStates = createHashMapFromArray (_snapshot select 9);
RPG_transactionIds = createHashMapFromArray (_snapshot select 10);
RPG_questParticipants = createHashMapFromArray (_snapshot select 11);

diag_log format ["[RPG] Loaded campaign state (schema %1).", RPG_stateSchemaVersion];
true
