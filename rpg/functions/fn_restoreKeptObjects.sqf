// Server, internal: brings back the objects with RPG_keepAfterQuest after a mission start, for quests with one
// of the given statuses. RPG_fnc_initQuestSystem calls it for ended quests before init.sqf, which can then
// use the objects, and for the others after their layers have spawned.
//   [["completed", "failed", "canceled"]] call RPG_fnc_restoreKeptObjects
// To get objects exactly as in Eden, the whole layer spawns and the rest is removed at once.
params ["_statuses"];

if (!isServer) exitWith {};
// In one go, so that nobody sees the rest of the layer.
if (canSuspend) exitWith {
    isNil {[_statuses] call RPG_fnc_restoreKeptObjects};
};

{
    private _stateKey = _x;
    (_stateKey splitString ":") params ["_questId", "_spawnSetId"];
    if (!(_stateKey in RPG_runtimeQuestAssets) && {([_questId] call RPG_fnc_getQuestStatus) in _statuses}) then {
        private _savedIds = (RPG_keptQuestObjects get _stateKey) apply {_x select 0};
        [_questId, _spawnSetId, true] call RPG_fnc_spawnQuestSet;

        // Leave out what was destroyed before the save.
        private _restored = [];
        {
            _x params ["_objectId", "_object"];
            if (_objectId in _savedIds) then {_restored pushBack _x} else {deleteVehicle _object};
        } forEach (RPG_keptQuestObjects getOrDefault [_stateKey, []]);
        RPG_keptQuestObjects set [_stateKey, _restored];
        [_questId, _spawnSetId] call RPG_fnc_removeWorldSet;
    };
} forEach (keys RPG_keptQuestObjects);
