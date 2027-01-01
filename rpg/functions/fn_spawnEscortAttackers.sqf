// Server: sends armed men after a player who escorts a civilian. They appear out of sight, roughly on the way to
// the goal. Returns false if there was no place for them.
params ["_questId", "_leader", "_goal"];

private _players = allPlayers select {alive _x};
private _position = [];
for "_i" from 1 to 20 do {
    private _candidate = (_leader getPos [120 + random 60, (_leader getDir _goal) - 60 + random 120])
        findEmptyPosition [0, 10, "C_man_1"];
    if (
        _candidate isNotEqualTo [] &&
        {!surfaceIsWater _candidate} &&
        {
            private _headPosition = (ATLToASL _candidate) vectorAdd [0, 0, 1.5];
            (_players findIf {
                (_x distance2D _candidate) < 100 ||
                {([vehicle _x, "VIEW"] checkVisibility [eyePos _x, _headPosition]) > 0.1}
            }) < 0
        }
    ) exitWith {_position = _candidate};
};
if (_position isEqualTo []) exitWith {false};

private _group = createGroup [east, true];
((RPG_runtimeQuestAssets get format ["%1:runtime", _questId]) select 1) pushBack _group;
// One more than there are players.
for "_i" from 0 to (count _players) do {
    _group createUnit [selectRandom RPG_civilianAttackerClasses, _position, [], 5, "NONE"];
};
_group setBehaviour "AWARE";
_group setCombatMode "RED";
_group setSpeedMode "FULL";
(_group addWaypoint [getPosATL _leader, 0]) setWaypointType "SAD";
true
