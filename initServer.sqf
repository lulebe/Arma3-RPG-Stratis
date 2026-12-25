call compile preprocessFileLineNumbers "rpg\config.sqf";
call compile preprocessFileLineNumbers "rpg\generated\questRegistry.sqf";
call RPG_fnc_initQuestSystem;
call RPG_fnc_initCivilians;
call RPG_fnc_initCivilianReputation;

#include "L_ambiDrive\init.sqf"

addMissionEventHandler ["Ended", {
    call RPG_fnc_saveCampaignState;
}];

addMissionEventHandler ["EntityRespawned", {
    params ["_newUnit", "_oldUnit"];
    private _characterId = [_oldUnit] call RPG_fnc_getCharacterId;
    if (_characterId isNotEqualTo "") then {
        _newUnit setVariable ["RPG_characterId", _characterId, true];
        [_newUnit, false] call RPG_fnc_initPlayerServer;
    };
}];
