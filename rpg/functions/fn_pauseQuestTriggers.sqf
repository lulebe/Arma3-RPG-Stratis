// Server, internal: puts the Eden triggers inside a quest's spawned world layers to sleep, or wakes them.
// World layers exist without an active quest, and a trigger that fires then would be used up:
// the quest could not be completed by it later. Other layers only exist before the quest starts when
// init.sqf spawns them, and their triggers may be what starts the quest, so those stay awake.
params [["_questId", ""], ["_isPaused", true]];

if (!isServer) exitWith {};
private _definition = RPG_questDefinitions select (RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId});
{
    private _assets = RPG_runtimeQuestAssets getOrDefault [format ["%1:%2", _questId, _x select 0], []];
    {
        if (!isNull _x) then {
            private _statements = _x getVariable ["RPG_pausedStatements", []];
            if (_isPaused && {_statements isEqualTo []}) then {
                _x setVariable ["RPG_pausedStatements", triggerStatements _x];
                _x setTriggerStatements ["false", "", ""];
            };
            if (!_isPaused && {_statements isNotEqualTo []}) then {
                _x setTriggerStatements _statements;
                _x setVariable ["RPG_pausedStatements", []];
            };
        };
    } forEach (_assets param [2, []]);
} forEach ((_definition select 8) select {(_x param [3, []]) isNotEqualTo []});
