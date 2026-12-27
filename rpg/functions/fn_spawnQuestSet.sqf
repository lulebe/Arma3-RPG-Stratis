// Server: spawns one spawn set (Eden layer) of an active quest. The framework calls this for
// start and trigger sets; quest code calls it for sets with "trigger": "manual".
//   [_questId, "reinforcements"] call RPG_fnc_spawnQuestSet
// Does nothing when the set already exists. Returns [success, message].
params [["_questId", ""], ["_spawnSetId", ""]];

if (!isServer) exitWith {
    [false, "Spawn sets can only run on the server."]
};

if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    diag_log format ["[RPG] Cannot spawn set '%1': quest '%2' is not active.", _spawnSetId, _questId];
    [false, format ["Quest '%1' is not active.", _questId]]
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

private _stateKey = format ["%1:%2", _questId, _spawnSetId];
if ((RPG_questSpawnSetStates getOrDefault [_stateKey, "available"]) isEqualTo "spawned") exitWith {
    [true, format ["Spawn set '%1' was already created.", _spawnSetId]]
};

private _spawnSet = _spawnSets select _spawnSetIndex;
private _layerName = _spawnSet select 1;
// Without spawnSets in the manifest the layer is -1: an empty whitelist spawns everything.
private _layerWhitelist = if (_layerName isEqualType "") then {[_layerName]} else {[]};
RPG_questSpawnSetStates set [_stateKey, "spawned"];

private _export = compile (preprocessFileLineNumbers (_definition select 7));
private _exportResult = [_layerWhitelist, [], [0, 0, 0], 0, []] call _export;
if (_exportResult isEqualType [] && {count _exportResult > 0}) then {
    RPG_runtimeQuestAssets set [_stateKey, _exportResult select 0];
};

diag_log format ["[RPG] Spawned set '%1' for quest '%2'.", _spawnSetId, _questId];
[] call RPG_fnc_markCampaignDirty;
[true, format ["Spawn set '%1' created.", _spawnSetId]]
