// Server, internal: runs the quest's optional steps.sqf in its own thread. Called when the quest
// starts and again when a running quest is restored at mission start.
// steps.sqf gets [_questId, _doneTasks]; _doneTasks lists the IDs of tasks that are no longer
// open, so it is [] for a fresh start.
params [["_questId", ""]];

if (!isServer) exitWith {};
private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_definitionIndex < 0) exitWith {};
private _stepsPath = (RPG_questDefinitions select _definitionIndex) param [13, ""];
if (_stepsPath isEqualTo "") exitWith {};

private _prefix = format ["task:%1:", _questId];
private _doneTasks = [];
{
    if ((_x find _prefix) isEqualTo 0 && {((RPG_taskRecords get _x) select 2) isNotEqualTo "assigned"}) then {
        _doneTasks pushBack (_x select [count _prefix]);
    };
} forEach (keys RPG_taskRecords);

[_questId] call RPG_fnc_stopQuestSteps;
private _stepsCode = compile (preprocessFileLineNumbers _stepsPath);
RPG_questStepThreads set [_questId, [_questId, _doneTasks] spawn _stepsCode];
diag_log format ["[RPG] Running steps of quest '%1'; finished tasks: %2.", _questId, _doneTasks];
