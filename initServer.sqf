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

// Merchants, teachers and other NPCs exported as agents. Runs in its own thread so a
// broken paste cannot stop the rest of the server start.
// setName does not work on units in multiplayer, so each exported name is also stored in
// RPG_dialogueName, which the server sends to every player with the dialogue.
[] spawn {
    private _code = preprocessFileLineNumbers "agents.sqf";
    // The preprocessor counts double quotes even inside single quotes. Keep their number in
    // this pattern even, or the #include below is not processed and the whole file fails.
    _code = _code regexReplace [
        '_this\s+setname\s+("[^"]*"(?:"[^"]*")*)/gi',
        '$&; _this setVariable ["RPG_dialogueName", $1, true]'
    ];
    [] call compile _code;
};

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
    };
}];
