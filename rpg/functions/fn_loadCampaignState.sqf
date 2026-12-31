if (!isServer) exitWith {false};

private _snapshot = missionProfileNamespace getVariable ["RPG_campaignSnapshot", []];
if (_snapshot isEqualTo []) exitWith {true};

if !(_snapshot isEqualType [] && {count _snapshot isEqualTo 16}) exitWith {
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

private _pairSets = _snapshot select [2, 8];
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
if !(_snapshot select 10 isEqualType [] && {
    (_snapshot select 10) findIf {
        !(_x isEqualType [] && {count _x isEqualTo 2} && {(_x select 0) isEqualType ""})
    } < 0
}) exitWith {
    diag_log "[RPG] Saved completed quest data is invalid; starting with fresh state.";
    false
};
if !(_snapshot select 11 isEqualType [] && {
    (_snapshot select 11) findIf {
        !(_x isEqualType [] && {count _x isEqualTo 2} && {(_x select 0) isEqualType ""})
    } < 0
}) exitWith {
    diag_log "[RPG] Saved merchant unlock data is invalid; starting with fresh state.";
    false
};
if !(_snapshot select 12 isEqualType [] && {
    (_snapshot select 12) findIf {
        !(_x isEqualType [] && {count _x isEqualTo 2} && {(_x select 0) isEqualType ""})
    } < 0
}) exitWith {
    diag_log "[RPG] Saved home data is invalid; starting with fresh state.";
    false
};
if !(_snapshot select 13 isEqualType [] && {
    (_snapshot select 13) findIf {
        !(_x isEqualType [] && {count _x isEqualTo 2} && {(_x select 0) isEqualType ""})
    } < 0
}) exitWith {
    diag_log "[RPG] Saved owned home data is invalid; starting with fresh state.";
    false
};
if !(_snapshot select 14 isEqualType [] && {
    (_snapshot select 14) findIf {
        !(_x isEqualTypeArray ["", []])
    } < 0
}) exitWith {
    diag_log "[RPG] Saved kept object data is invalid; starting with fresh state.";
    false
};

RPG_campaignProgress = _snapshot select 1;
RPG_questStates = createHashMapFromArray (_snapshot select 2);
RPG_completedQuestIds = createHashMapFromArray (_snapshot select 10);
RPG_civilianQuestSerial = 0;

RPG_questCheckpoints = createHashMapFromArray (_snapshot select 3);
RPG_savedSpawnSetStates = createHashMapFromArray (_snapshot select 4);
// Nothing is spawned yet, but world layers that were cleared stay cleared.
RPG_questSpawnSetStates = createHashMapFromArray ((_snapshot select 4) select {(_x select 1) isEqualTo "cleared"});
RPG_characterStates = [_snapshot select 5] call RPG_fnc_characterRecordsFromPairs;
RPG_taskRecords = createHashMapFromArray (_snapshot select 6);
RPG_journalEntries = createHashMapFromArray (_snapshot select 7);
RPG_factionReputation = createHashMapFromArray (_snapshot select 8);
RPG_questParticipants = createHashMapFromArray (_snapshot select 9);
RPG_merchantUnlocks = createHashMapFromArray (_snapshot select 11);
RPG_homes = createHashMapFromArray (_snapshot select 12);
RPG_ownedHomes = createHashMapFromArray (_snapshot select 13);
RPG_metNpcs = +(_snapshot select 15);
// RPG_fnc_restoreKeptObjects creates the objects.
RPG_keptQuestObjects = createHashMapFromArray ((_snapshot select 14) apply {
    [_x select 0, (_x select 1) apply {[_x, objNull]}]
});

private _taskIdsToRemove = (keys RPG_taskRecords) select {
    // Finished steps of a running quest stay, so its init.sqf does not add them again.
    private _questId = (_x splitString ":") param [1, ""];
    ((RPG_taskRecords get _x) param [2, ""]) isNotEqualTo "assigned" &&
    {(RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active"}
};
{
    RPG_taskRecords deleteAt _x;
} forEach _taskIdsToRemove;

{
    private _questId = _x;
    if ((_questId find "civilian_") isEqualTo 0) then {
        private _parts = _questId splitString "_";
        private _serial = parseNumber (_parts select (count _parts - 1));
        if (_serial > RPG_civilianQuestSerial) then {
            RPG_civilianQuestSerial = _serial;
        };
    };
} forEach (keys RPG_completedQuestIds);

{
    private _questId = _x;
    if ((_questId find "civilian_") isEqualTo 0) then {
        private _parts = _questId splitString "_";
        private _serial = parseNumber (_parts select (count _parts - 1));
        if (_serial > RPG_civilianQuestSerial) then {
            RPG_civilianQuestSerial = _serial;
        };
    };
    if (
        (_questId find "civilian_") isEqualTo 0 &&
        {(RPG_questStates getOrDefault [_questId, "available"]) isEqualTo "active"}
    ) then {
        RPG_questStates deleteAt _questId;
        RPG_questCheckpoints deleteAt _questId;
        RPG_questParticipants set [_questId, []];
        private _taskId = format ["task:%1", _questId];
        RPG_taskRecords deleteAt _taskId;
        [_questId] call RPG_fnc_cleanupQuest;

        private _runtimeDefinitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
        if (_runtimeDefinitionIndex >= 0) then {
            RPG_questDefinitions deleteAt _runtimeDefinitionIndex;
        };

        {
            if ((_x getVariable ["RPG_civilianQuestId", ""]) isEqualTo _questId) then {
                deleteVehicle _x;
            };
        } forEach (entities "EmptyDetector");

        private _givers = (allUnits + (entities "CAManBase") + agents) select {
            (_x getVariable ["RPG_civilianQuestActiveId", ""]) isEqualTo _questId
        };
        {
            _x setVariable ["RPG_civilianQuestActive", false];
            _x setVariable ["RPG_civilianQuestActiveId", ""];
            // Loading removed the quest, so the giver can offer it again.
            _x setVariable ["RPG_civilianOffersQuest", true, true];
            [_x, _questId, "status"] call RPG_fnc_removeQuestDialogueTopic;
            [_x, _questId, "bag-return"] call RPG_fnc_removeQuestDialogueTopic;
            [_x, _questId, "cancel"] call RPG_fnc_removeQuestDialogueTopic;

            private _target = _x getVariable ["RPG_civilianQuestTarget", objNull];
            if (!isNull _target) then {
                [_target, "civilianquest:bag"] call RPG_fnc_removeInteractionOption;
                [_target, "civilianquest:scout"] call RPG_fnc_removeInteractionOption;
                [_target, "civilianquest:message"] call RPG_fnc_removeDialogueTopic;
                [_target] call RPG_fnc_removeInteractionMarker;
                deleteVehicle _target;
            };
            _x setVariable ["RPG_civilianQuestTarget", objNull];
            [_x] call RPG_fnc_endCivilianPersistence;
        } forEach _givers;
    };
} forEach (keys RPG_questStates);

diag_log format ["[RPG] Loaded campaign state (schema %1).", RPG_stateSchemaVersion];
true
