// Server, internal: stops the quest's steps.sqf when the quest ends, so nothing in it can wait
// forever or spawn things afterwards. When steps.sqf itself ends the quest it runs to its end.
params [["_questId", ""]];

if (!isServer) exitWith {};
private _thread = RPG_questStepThreads getOrDefault [_questId, scriptNull];
RPG_questStepThreads deleteAt _questId;
if (isNil "_thisScript" || {_thisScript isNotEqualTo _thread}) then {
    terminate _thread;
};
