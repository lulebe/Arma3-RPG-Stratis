// Server: finds [position, direction] on the street side of a house near a
// player, outside every player's view and distance band. Returns [] on failure.
params [["_players", [], [[]]]];

if (_players isEqualTo []) exitWith { [] };

private _anchor = selectRandom _players;
private _center = getPosATL _anchor;
private _houses = nearestTerrainObjects [
    _center, ["BUILDING", "HOUSE"], RPG_civilianSpawnMaxDistance, false, true
];
_houses = _houses select {
    (_x distance2D _center) >= RPG_civilianSpawnMinDistance &&
    {count (_x buildingPos -1) > 0}
};
if (_houses isEqualTo []) exitWith { [] };

private _result = [];
for "_i" from 1 to 6 do {
    private _house = selectRandom _houses;
    private _direction = random 360;
    private _radius = (boundingBoxReal _house) select 2;
    private _candidate = _house getPos [_radius * 0.6 + 3, _direction];
    _candidate = _candidate findEmptyPosition [0, 4, "C_man_1"];

    if (
        _candidate isNotEqualTo [] &&
        {!surfaceIsWater _candidate} &&
        {
            (_players findIf {
                (_x distance2D _candidate) < RPG_civilianSpawnMinDistance ||
                {([objNull, "VIEW"] checkVisibility [
                    eyePos _x,
                    AGLToASL (_candidate vectorAdd [0, 0, 1.5])
                ]) > 0.1}
            }) < 0
        } &&
        {
            (RPG_civilians findIf {
                alive _x && {(_x distance2D _candidate) < 8}
            }) < 0
        }
    ) exitWith {
        // Face away from the house, toward the street.
        _result = [_candidate, _direction];
    };
};
_result
