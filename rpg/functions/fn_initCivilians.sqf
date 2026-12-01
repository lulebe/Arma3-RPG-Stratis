// Server: starts ambient civilians. Recreates persisted civilians from the
// campaign state, then runs the spawn/cleanup loop.
if (!isServer) exitWith {};
if (!isNil "RPG_civilians") exitWith {};

RPG_civilians = [];

{
    if (_x find "civilian:" == 0) then {
        (RPG_worldEntityStates get _x) params ["_class", "_position", "_direction"];
        private _civilian = [_position, _direction, false, false, _class] call RPG_fnc_spawnCivilian;
        if (!isNull _civilian) then {
            _civilian setVariable ["RPG_civilianPersistent", true, true];
            _civilian setVariable ["RPG_civilianKey", _x];
            _civilian setPosATL _position;
        };
    };
} forEach (keys RPG_worldEntityStates);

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
                {(count (RPG_civilians select {alive _x})) < _cap}
            } do {
                _spawned = _spawned + 1;
                private _spot = [_players] call RPG_fnc_findCivilianSpawn;
                if (_spot isEqualTo []) exitWith {};

                private _wander = random 1 < RPG_civilianWanderChance;
                private _offersQuest = false;
                if (!_wander && {random 1 < RPG_civilianQuestChance}) then {
                    private _giverCount = count (RPG_civilians select {
                        alive _x && {_x getVariable ["RPG_civilianOffersQuest", false]}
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
