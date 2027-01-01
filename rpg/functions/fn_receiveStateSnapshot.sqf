params [["_snapshot", []]];

// A host gets its snapshot by a direct call, which can run inside another player's request.
if (!isServer && {remoteExecutedOwner > 0} && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
// Not initialized yet: initPlayerLocal.sqf requests a snapshot when it is.
if (isNil "RPG_questDefinitions") exitWith {};
if !(_snapshot isEqualType [] && {count _snapshot isEqualTo 13}) exitWith {
    diag_log "[RPG] Ignored malformed state snapshot.";
};
if ((_snapshot select 0) isNotEqualTo RPG_stateSchemaVersion) exitWith {
    diag_log "[RPG] Ignored state snapshot with an unsupported schema.";
};

RPG_clientCampaignProgress = _snapshot select 1;
RPG_clientQuestStates = createHashMapFromArray (_snapshot select 2);
RPG_clientQuestCheckpoints = createHashMapFromArray (_snapshot select 3);
RPG_clientTaskRecords = createHashMapFromArray (_snapshot select 4);
if (!isServer) then {
    // Runtime civilian quests are only defined on the server; rebuild their Hub entries from the synced tasks.
    RPG_questDefinitions = RPG_questDefinitions select {((_x select 0) find "civilian_") isNotEqualTo 0};
    {
        private _task = RPG_clientTaskRecords getOrDefault [format ["task:%1", _x], []];
        if ((_x find "civilian_") isEqualTo 0 && {_task isNotEqualTo []}) then {
            private _reward = RPG_civilianQuestRewards getOrDefault [(_x splitString "_") select 1, [0, 0]];
            RPG_questDefinitions pushBack [
                _x, _task select 0, [], 0, 0, _reward select 0, _reward select 1, "", [], "", _task select 1, "", true
            ];
        };
    } forEach (keys RPG_clientQuestStates);
};
RPG_clientFactionReputation = createHashMapFromArray (_snapshot select 5);
RPG_clientQuestSpawnSetStates = createHashMapFromArray (_snapshot select 8);
RPG_clientHomes = createHashMapFromArray (_snapshot select 11);
RPG_clientOwnedHomes = createHashMapFromArray (_snapshot select 12);
missionNamespace setVariable ["RPG_homeClientRecords", RPG_clientHomes];
[] call RPG_fnc_initHomeClient;
[] call RPG_fnc_syncTaskPresentation;

private _characterId = _snapshot select 6;
if (_characterId isNotEqualTo "") then {
    private _oldMoney = [RPG_clientCharacterState, "money", 0] call RPG_fnc_characterRecordGet;
    RPG_clientCharacterId = _characterId;
    RPG_clientCharacterState = [_snapshot select 7] call RPG_fnc_characterRecordFromArray;
    RPG_clientMerchantUnlocks = createHashMapFromArray ((_snapshot select 10) apply {[_x, true]});
    // Snapshots come for many reasons. Only a new balance rebuilds an open merchant window or home terminal.
    if (([RPG_clientCharacterState, "money", 0] call RPG_fnc_characterRecordGet) isNotEqualTo _oldMoney) then {
        [] call RPG_fnc_refreshMerchantMenu;
        [] call RPG_fnc_refreshHomeTerminal;
    };
};

RPG_clientStateReceived = true;
if (hasInterface && {!(isNull (uiNamespace getVariable ["RPG_display", displayNull]))}) then {
    [] call RPG_fnc_refreshRpgMenu;
};
