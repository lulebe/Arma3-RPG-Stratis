// Server: true if a civilian quest may send players to this position: on land, outside no-spawn areas
// and outside the world layers of quests, whose enemies are still there.
params ["_position"];

if (
    surfaceIsWater _position ||
    {(RPG_civilianNoSpawnMarkers findIf {_position inArea _x}) >= 0}
) exitWith {false};

(RPG_questDefinitions findIf {
    private _questId = _x select 0;
    ([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "completed" &&
    {
        ((_x select 8) findIf {
            private _worldTrigger = _x param [3, []];
            _worldTrigger isNotEqualTo [] &&
            {!([_questId, _x select 0] call RPG_fnc_isQuestSetCleared)} &&
            {_position inArea ([_worldTrigger select 0] + (_worldTrigger select 1))}
        }) >= 0
    }
}) < 0
