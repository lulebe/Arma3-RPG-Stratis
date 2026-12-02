RPG_clientStateReceived = false;
RPG_clientQuestStates = createHashMap;
RPG_clientQuestCheckpoints = createHashMap;
RPG_clientTaskRecords = createHashMap;
RPG_clientJournalEntries = createHashMap;
RPG_clientFactionReputation = createHashMap;
RPG_clientQuestSpawnSetStates = createHashMap;
RPG_clientCharacterState = [] call RPG_fnc_characterRecordNew;
call compile preprocessFileLineNumbers "rpg\config.sqf";
call compile preprocessFileLineNumbers "rpg\generated\questRegistry.sqf";

[] spawn {
    waitUntil {!isNull player};
    [] call RPG_fnc_addPlayerMenuAction;
    call RPG_fnc_initInteractionHoldActions;
    [player] call RPG_fnc_initMedicalUnit;
    [player] call RPG_fnc_initSkillSystem;
    call RPG_fnc_initHud;
    if (RPG_clientStateReceived) then {
        [] call RPG_fnc_syncTaskPresentation;
    };
};
