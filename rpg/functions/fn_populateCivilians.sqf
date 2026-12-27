// Server, scheduled: one spawn pass. Fills up the surroundings of the player with the fewest
// civilians, in bursts while they are nearly empty. When RPG_civilianMaxCount is reached, it
// first removes civilians that are out of every player's spawn range.
private _players = allPlayers select {alive _x};
private _centers = call RPG_fnc_getCivilianCenters;
if (_centers isEqualTo []) exitWith {};

private _ambient = RPG_civilians select {
    alive _x && {!(_x getVariable ["RPG_civilianPersistent", false])}
};

private _ranked = [];
{
    private _center = _x;
    private _localCount = {(_x distance2D _center) <= RPG_civilianSpawnMaxDistance} count _ambient;
    _ranked pushBack [_localCount, _forEachIndex];
} forEach _centers;
_ranked sort true;

private _spawned = 0;
{
    if (_spawned > 0) exitWith {};
    _x params ["_localCount", "_centerIndex"];
    private _center = _centers select _centerIndex;

    private _houses = (nearestTerrainObjects [
        _center, ["BUILDING", "HOUSE"], RPG_civilianSpawnMaxDistance, false, true
    ]) select {
        private _house = _x;
        (boundingBoxReal _house) params ["_min", "_max"];
        private _size = _max vectorDiff _min;
        // Leaves out sheds, tanks and other small objects of the same map type.
        (_size select 0) >= 4 &&
        {(_size select 1) >= 4} &&
        {(_size select 2) >= 2.5} &&
        {(RPG_civilianNoSpawnMarkers findIf {_house inArea _x}) < 0}
    };

    // A few lone houses get a few civilians, so they do not use up the limit before a town.
    private _target = RPG_civilianMaxCount min ceil ((count _houses) * RPG_civilianPerBuilding);
    private _missing = _target - _localCount;
    if (_missing > 0) then {
        private _batch = 1;
        if (_localCount < _target / 2) then {
            _batch = RPG_civilianSpawnBurst min _missing;
        };

        private _room = RPG_civilianMaxCount - count _ambient;
        if (_room < _batch) then {
            private _spare = _ambient select {
                private _civilian = _x;
                !((_civilian getVariable ["RPG_dialogueSession", 0]) isEqualType createHashMap) &&
                {(_centers findIf {(_x distance2D _civilian) <= RPG_civilianSpawnMaxDistance}) < 0} &&
                {(_players findIf {(_x distance2D _civilian) < RPG_civilianSpawnHiddenDistance}) < 0}
            };
            _spare resize ((_batch - _room) min count _spare);
            {
                [_x] call RPG_fnc_removeInteractionMarker;
                deleteVehicle _x;
            } forEach _spare;
            RPG_civilians = RPG_civilians - _spare;
            _batch = _batch min (_room + count _spare);
        };

        for "_i" from 1 to _batch do {
            private _spot = [_houses, _players] call RPG_fnc_findCivilianSpawn;
            if (_spot isEqualTo []) exitWith {};

            private _wander = random 1 < RPG_civilianWanderChance;
            private _offersQuest = !_wander && {random 1 < RPG_civilianQuestChance};
            private _civilian = [_spot select 0, _spot select 1, _wander, _offersQuest] call RPG_fnc_spawnCivilian;
            if (!isNull _civilian) then {
                RPG_civilians pushBack _civilian;
                _spawned = _spawned + 1;
            };
        };
    };
} forEach _ranked;
