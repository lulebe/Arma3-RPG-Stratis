call compile preprocessFileLineNumbers "rpg\config.sqf";
call compile preprocessFileLineNumbers "rpg\generated\questRegistry.sqf";
call RPG_fnc_initQuestSystem;
call RPG_fnc_initCivilians;
call RPG_fnc_initAmbientDialogue;
[] call RPG_fnc_refreshHomeMarkers;
[] call RPG_fnc_refreshHomeTerminals;
call RPG_fnc_initCivilianReputation;
call RPG_fnc_initVehicleSpawns;
call RPG_fnc_startWeatherCycle;

[] spawn {
    waitUntil {!isNil "RPG_homes" && {!isNil "RPG_ownedHomes"}};
    sleep 1;
    {
        private _homeId = vehicleVarName _x;
        if (
            _homeId isNotEqualTo "" &&
            {(RPG_homes getOrDefault [_homeId, []]) isNotEqualTo []}
        ) then {
            private _record = RPG_homes get _homeId;
            [_x, _homeId, _record select 1, _record select 3, _record select 4, _record select 5, _record select 6]
                call RPG_fnc_registerHome;
        };
    } forEach (allMissionObjects "Logic");
};

#include "L_ambiDrive\init.sqf"

addMissionEventHandler ["Ended", {
    call RPG_fnc_saveCampaignState;
}];

addMissionEventHandler ["EntityRespawned", {
    params ["_newUnit", "_oldUnit"];
    private _characterId = [_oldUnit] call RPG_fnc_getCharacterId;
    if (_characterId isNotEqualTo "") then {
        _newUnit setVariable ["RPG_characterId", _characterId, true];
        [_newUnit, false] spawn RPG_fnc_initPlayerServer;

        // The player respawns with their gear, so the body and the weapons it dropped must not stay.
        [_oldUnit] spawn {
            params ["_body"];
            sleep 1; // onPlayerRespawn.sqf still reads the body
            {deleteVehicle _x} forEach (getCorpseWeaponholders _body);
            private _vehicle = objectParent _body;
            if (isNull _vehicle) then {
                deleteVehicle _body;
            } else {
                [_vehicle, _body] remoteExecCall ["deleteVehicleCrew", _vehicle];
            };
        };
    };
}];
