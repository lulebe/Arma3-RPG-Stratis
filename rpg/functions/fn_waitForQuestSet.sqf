// Server, scheduled: waits until a spawn set of a quest exists, however it is spawned (at the
// start, by its trigger, on demand, or restored after loading). Its Eden variable names are
// set by then. Returns false when the quest ended instead.
//   if !([_questId, "main"] call RPG_fnc_waitForQuestSet) exitWith {};
params [["_questId", ""], ["_spawnSetId", ""]];

if (!isServer || {!canSuspend}) exitWith {
    diag_log format ["[RPG] waitForQuestSet '%1:%2' must run in scheduled server code.", _questId, _spawnSetId];
    false
};

private _stateKey = format ["%1:%2", _questId, _spawnSetId];
waitUntil {
    sleep 0.5;
    _stateKey in RPG_runtimeQuestAssets ||
    {(RPG_questStates getOrDefault [_questId, "available"]) in ["completed", "failed", "canceled"]}
};
_stateKey in RPG_runtimeQuestAssets
