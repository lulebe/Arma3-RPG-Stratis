params [["_snapshot", [], [[]]]];

if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
if !(_snapshot isEqualType [] && {count _snapshot isEqualTo 11}) exitWith {
    diag_log "[RPG] Ignored malformed state snapshot.";
};
if ((_snapshot select 0) isNotEqualTo RPG_stateSchemaVersion) exitWith {
    diag_log "[RPG] Ignored state snapshot with an unsupported schema.";
};

RPG_clientCampaignProgress = _snapshot select 1;
RPG_clientQuestStates = createHashMapFromArray (_snapshot select 2);
RPG_clientQuestCheckpoints = createHashMapFromArray (_snapshot select 3);
RPG_clientTaskRecords = createHashMapFromArray (_snapshot select 4);
RPG_clientJournalEntries = createHashMapFromArray (_snapshot select 5);
RPG_clientFactionReputation = createHashMapFromArray (_snapshot select 6);
RPG_clientWorldEntityStates = createHashMapFromArray (_snapshot select 7);
RPG_clientQuestSpawnSetStates = createHashMapFromArray (_snapshot select 10);
[] call RPG_fnc_syncTaskPresentation;

private _characterId = _snapshot select 8;
if (_characterId isNotEqualTo "") then {
    RPG_clientCharacterId = _characterId;
    RPG_clientCharacterState = _snapshot select 9;
};

RPG_clientStateReceived = true;
if (hasInterface && {!(isNull (uiNamespace getVariable ["RPG_display", displayNull]))}) then {
    [] call RPG_fnc_refreshRpgMenu;
};
