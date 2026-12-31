params ["_player", "_didJIP"];

RPG_clientStateReceived = false;
RPG_clientQuestStates = createHashMap;
RPG_clientQuestCheckpoints = createHashMap;
RPG_clientTaskRecords = createHashMap;
RPG_clientJournalEntries = createHashMap;
RPG_clientFactionReputation = createHashMap;
RPG_clientQuestSpawnSetStates = createHashMap;
RPG_clientHomes = createHashMap;
RPG_clientOwnedHomes = createHashMap;
RPG_clientMerchantUnlocks = createHashMap;
RPG_clientCharacterState = [] call RPG_fnc_characterRecordNew;
RPG_playerGear = []; // last recorded gear of this player, as getUnitLoadout returns it
RPG_skillReadyAt = createHashMap; // skill ID -> time its key works again
RPG_gearUnit = objNull; // the body whose gear is recorded
call compile preprocessFileLineNumbers "rpg\config.sqf";
call compile preprocessFileLineNumbers "rpg\generated\questRegistry.sqf";

addMissionEventHandler ["Loaded", {
    call RPG_fnc_onSavegameLoaded;
}];

[_didJIP] spawn {
    params ["_didJIP"];
    waitUntil {!isNull player};
    if (isServer) then {
        [player, _didJIP] spawn RPG_fnc_initPlayerServer;
    } else {
        [player, _didJIP] remoteExec ["RPG_fnc_initPlayerServer", 2];
    };
    [] call RPG_fnc_addPlayerMenuAction;
    call RPG_fnc_initInteractionHoldActions;
    [player] call RPG_fnc_initMedicalUnit;
    [player] call RPG_fnc_initSkillSystem;
    call RPG_fnc_initSkillKeys;
    call RPG_fnc_initLootBlock;
    [player] call RPG_fnc_addSearchAction;
    [player] call RPG_fnc_addRepairAction;
    [] spawn RPG_fnc_initPlayerGear;
    call RPG_fnc_initHud;
    call RPG_fnc_initHomeClient;
    if (RPG_clientStateReceived) then {
        [] call RPG_fnc_syncTaskPresentation;
    };
};
