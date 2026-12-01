// Server: starts ambient civilians. It removes obsolete civilian world-state
// records, recovers savegame-loaded ambient units, and runs the spawn/cleanup loop.
// Runtime civilian quests and persistent quest-giver units are not recreated here.
if (!isServer) exitWith {};
if (!isNil "RPG_civilians") exitWith {};

RPG_civilians = [];

// World recreation is intentionally not used for civilian quest givers.
// Remove stale records left by older builds.
private _obsoleteCivilianKeys = (keys RPG_worldEntityStates) select {
    (_x find "civilian:") isEqualTo 0
};
{
    RPG_worldEntityStates deleteAt _x;
} forEach _obsoleteCivilianKeys;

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
                [_civilian] call RPG_fnc_createQuestMarker;
            };
        };
    };
} forEach _existingUnits;

if (_obsoleteCivilianKeys isNotEqualTo []) then {
    [] call RPG_fnc_markCampaignDirty;
};

if (!RPG_civilianEnabled) exitWith {};

[] spawn {
    waitUntil {time > 0};
    while {true} do {
        sleep RPG_civilianTickSeconds;
        private _players = allPlayers select {alive _x};
        if (_players isNotEqualTo []) then {
            call RPG_fnc_updateCivilians;

            private _cap = RPG_civilianMaxCount min 20;
            private _spawned = 0;
            while {
                _spawned < 2 &&
                {(count (RPG_civilians select {
                    alive _x && {!(_x getVariable ["RPG_civilianPersistent", false])}
                })) < _cap}
            } do {
                _spawned = _spawned + 1;
                private _spot = [_players] call RPG_fnc_findCivilianSpawn;
                if (_spot isEqualTo []) exitWith {};

                private _wander = random 1 < RPG_civilianWanderChance;
                private _offersQuest = false;
                if (!_wander && {random 1 < RPG_civilianQuestChance}) then {
                    private _giverCount = count (RPG_civilians select {
                        alive _x &&
                        {!(_x getVariable ["RPG_civilianPersistent", false])} &&
                        {_x getVariable ["RPG_civilianOffersQuest", false]}
                    });
                    _offersQuest = _giverCount < RPG_civilianMaxQuestGivers;
                };

                private _civilian = [_spot select 0, _spot select 1, _wander, _offersQuest] call RPG_fnc_spawnCivilian;
                if (!isNull _civilian) then {
                    RPG_civilians pushBack _civilian;
                };
            };
        };
    };
};
