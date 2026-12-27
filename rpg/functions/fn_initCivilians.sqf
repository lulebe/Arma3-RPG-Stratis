// Server: starts ambient civilians. It recovers savegame-loaded ambient units
// and runs the spawn/cleanup loop.
// Runtime civilian quests and persistent quest-giver units are not recreated here.
if (!isServer) exitWith {};
if (!isNil "RPG_civilians") exitWith {};

RPG_civilians = [];

// Area markers placed in Eden. They are hidden on the map in the game.
RPG_civilianNoSpawnMarkers = allMapMarkers select {
    (toLower _x) find RPG_civilianNoSpawnPrefix == 0
};
{
    _x setMarkerAlpha 0;
    if !(markerShape _x in ["RECTANGLE", "ELLIPSE"]) then {
        diag_log format ["RPG: marker '%1' has no area, so it does not keep civilians out.", _x];
    };
} forEach RPG_civilianNoSpawnMarkers;

// A mission/savegame may already contain agents or units from before restore.
// Track them instead of recreating or deleting them immediately.
private _existingUnits = (allUnits + (entities "CAManBase") + agents);
{
    private _civilian = _x;
    if (
        !isNull _civilian &&
        {alive _civilian} &&
        {!isPlayer _civilian} &&
        {_civilian getVariable ["RPG_ambientCivilian", false] ||
         {_civilian getVariable ["RPG_civilianPersistent", false]}}
    ) then {
        if ((RPG_civilians findIf {_x isEqualTo _civilian}) < 0) then {
            RPG_civilians pushBack _civilian;
            if (
                !(_civilian getVariable ["RPG_civilianPersistent", false]) &&
                {_civilian getVariable ["RPG_civilianOffersQuest", false]}
            ) then {
                [_civilian] call RPG_fnc_registerCivilianQuestGiver;
            };
        };
    };
} forEach _existingUnits;

if (!RPG_civilianEnabled) exitWith {};

[] spawn {
    waitUntil {time > 0};
    private _nextMaintenance = 0;
    while {true} do {
        sleep RPG_civilianSpawnTickSeconds;
        if ((allPlayers findIf {alive _x}) >= 0) then {
            if (time >= _nextMaintenance) then {
                _nextMaintenance = time + RPG_civilianTickSeconds;
                call RPG_fnc_updateCivilians;
            };
            call RPG_fnc_populateCivilians;
        };
    };
};
