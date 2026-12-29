// Server, internal: puts the Eden triggers inside a quest's spawned layers to sleep, or wakes them.
// World layers exist without an active quest, and a trigger that fires then would be used up:
// the quest could not be completed by it later.
params [["_questId", ""], ["_isPaused", true]];

if (!isServer) exitWith {};
private _prefix = format ["%1:", _questId];
{
    if ((_x find _prefix) isEqualTo 0) then {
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
        } forEach ((RPG_runtimeQuestAssets get _x) select 2);
    };
} forEach (keys RPG_runtimeQuestAssets);
