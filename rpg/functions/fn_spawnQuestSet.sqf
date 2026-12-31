// Server: spawns one spawn set (Eden layer) of a quest that is available or active. The framework calls
// this for start and trigger sets; quest code calls it for everything else, for example in init.sqf for a
// quest giver. The set is removed when the quest ends, except objects with RPG_keepAfterQuest.
//   [_questId, "reinforcements"] call RPG_fnc_spawnQuestSet
// Does nothing when the set already exists or the quest has ended. Returns [success, message].
// World layers ("world": true) also spawn after a quest was failed or canceled, see RPG_fnc_updateWorldSets.
// The third argument is internal: RPG_fnc_restoreKeptObjects spawns sets of quests that have ended.
params [["_questId", ""], ["_spawnSetId", ""], ["_isRestore", false]];

if (!isServer) exitWith {
    [false, "Spawn sets can only run on the server."]
};

// In one go, so that a layer is never half there when its trigger and another script ask for it.
if (canSuspend) exitWith {
    private _arguments = _this;
    private _result = [false, "The spawn set could not be created."];
    isNil {_result = _arguments call RPG_fnc_spawnQuestSet};
    _result
};

private _definitionIndex = RPG_questDefinitions findIf { (_x select 0) isEqualTo _questId };
if (_definitionIndex < 0) exitWith {
    [false, format ["Unknown quest '%1'.", _questId]]
};

private _definition = RPG_questDefinitions select _definitionIndex;
private _spawnSets = _definition select 8;
private _spawnSetIndex = _spawnSets findIf { (_x select 0) isEqualTo _spawnSetId };
if (_spawnSetIndex < 0) exitWith {
    diag_log format ["[RPG] Unknown spawn set '%1' in quest '%2'.", _spawnSetId, _questId];
    [false, format ["Unknown spawn set '%1' in quest '%2'.", _spawnSetId, _questId]]
};

private _spawnSet = _spawnSets select _spawnSetIndex;
private _isWorldSet = (_spawnSet param [3, []]) isNotEqualTo [];
private _questStatus = RPG_questStates getOrDefault [_questId, "available"];
private _hasEnded = _questStatus in ["completed", "failed", "canceled"];
if (!_isRestore && {_hasEnded} && {!_isWorldSet || {_questStatus isEqualTo "completed"}}) exitWith {
    [false, format ["Quest '%1' has ended.", _questId]]
};

private _stateKey = format ["%1:%2", _questId, _spawnSetId];
private _setState = RPG_questSpawnSetStates getOrDefault [_stateKey, "available"];
if (_setState isEqualTo "spawned" || {_stateKey in RPG_runtimeQuestAssets}) exitWith {
    [true, format ["Spawn set '%1' was already created.", _spawnSetId]]
};

private _layerName = _spawnSet select 1;
// Without spawnSets in the manifest the layer is -1: an empty whitelist spawns everything.
private _layerWhitelist = if (_layerName isEqualType "") then {[_layerName]} else {[]};
private _isCleared = _setState isEqualTo "cleared";
if (!_isCleared) then {RPG_questSpawnSetStates set [_stateKey, "spawned"]};

// The export also stores each layer in a variable named "<scenario>_<layer>". That can be the name
// of a trigger, so put the trigger back afterwards.
private _triggerNames = (_spawnSets apply {_x select 2}) select {!(_x in ["", "manual"])};
private _triggers = _triggerNames apply {missionNamespace getVariable [_x, objNull]};

// Objects kept from an earlier visit are about to be created again. Lost ones are not, so they stay.
private _losses = RPG_worldSetLosses getOrDefault [_stateKey, []];
{
    _x params ["_objectId", "_object"];
    if (!isNull _object && {!(_objectId in _losses)}) then {deleteVehicle _object};
} forEach (RPG_keptQuestObjects getOrDefault [_stateKey, []]);
RPG_keptQuestObjects deleteAt _stateKey;

private _export = compile (preprocessFileLineNumbers (_definition select 7));
private _exportResult = [_layerWhitelist, [], [0, 0, 0], 0, []] call _export;
if (_exportResult isEqualType [] && {count _exportResult > 0}) then {
    private _objects = (_exportResult select 0) select 0;
    private _objectIds = (_exportResult param [1, []]) param [0, []];
    RPG_runtimeQuestAssets set [_stateKey, (_exportResult select 0) + [_objectIds]];

    // Characters exported as agents leave their Eden groups behind without units.
    {
        if (units _x isEqualTo []) then {deleteGroup _x};
    } forEach ((_exportResult select 0) select 1);

    // Leave out what the players already killed, destroyed or took on an earlier visit.
    private _enemies = [];
    private _keptObjects = [];
    {
        if (!isNull _x) then {
            private _isEnemy = _x isKindOf "CAManBase" && {((side group _x) getFriend independent) < 0.6};
            if ((_objectIds param [_forEachIndex, -1]) in _losses || {_isCleared && _isEnemy}) then {
                deleteVehicle _x;
            } else {
                if (_isEnemy) then {_enemies pushBack _x};
                if (_isWorldSet) then {_x setVariable ["RPG_worldPosition", getPosWorld _x]};
                if (_x getVariable ["RPG_keepAfterQuest", false]) then {
                    _keptObjects pushBack [_objectIds param [_forEachIndex, -1], _x];
                };
            };
        };
    } forEach _objects;
    // A scripted group's formation faces north until told otherwise, and the AI turns to it.
    {
        if (!isNull _x && {_x isKindOf "CAManBase"} && {leader _x isEqualTo _x}) then {
            group _x setFormDir (getDir _x);
        };
    } forEach _objects;
    RPG_questSetEnemies set [_stateKey, _enemies];
    if (_keptObjects isNotEqualTo []) then {RPG_keptQuestObjects set [_stateKey, _keptObjects]};
};
{
    if (_x isEqualType objNull && {!isNull _x}) then {
        missionNamespace setVariable [_triggerNames select _forEachIndex, _x];
    };
} forEach _triggers;
if (_questStatus isNotEqualTo "active") then {[_questId, true] call RPG_fnc_pauseQuestTriggers};

diag_log format ["[RPG] Spawned set '%1' for quest '%2'.", _spawnSetId, _questId];
[] call RPG_fnc_markCampaignDirty;
[true, format ["Spawn set '%1' created.", _spawnSetId]]
