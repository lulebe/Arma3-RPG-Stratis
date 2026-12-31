// Server: deletes the spawned layers of a quest. World layers stay, because the place outlives the
// quest; RPG_fnc_updateWorldSets removes them when no player is near. With a spawn set ID, only
// that layer is deleted, also when it is a world layer. Objects with RPG_keepAfterQuest always stay.
params [["_questId", ""], ["_spawnSetId", ""]];

if (!isServer) exitWith {[false, "Quest assets can only be cleaned up by the server."]};
if (_questId isEqualTo "") exitWith {[false, "A quest id is required."]};

private _prefix = format ["%1:", _questId];
private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
private _keptKeys = [];
if (_spawnSetId isEqualTo "" && {_definitionIndex >= 0}) then {
    private _worldSets = ((RPG_questDefinitions select _definitionIndex) select 8) select {
        (_x param [3, []]) isNotEqualTo []
    };
    _keptKeys = _worldSets apply {_prefix + (_x select 0)};
};
private _isIncluded = {
    params ["_key"];
    if (_spawnSetId isNotEqualTo "") exitWith {_key isEqualTo (_prefix + _spawnSetId)};
    (_key find _prefix) isEqualTo 0 && {!(_key in _keptKeys)}
};
private _assetKeys = (keys RPG_runtimeQuestAssets) select {[_x] call _isIncluded};
private _spawnStateKeys = [];
{
    if (([_x] call _isIncluded) && {!(_x in _spawnStateKeys)}) then {
        _spawnStateKeys pushBack _x;
    };
} forEach ((keys RPG_questSpawnSetStates) + (keys RPG_savedSpawnSetStates));

{
    private _stateKey = _x;
    private _collections = RPG_runtimeQuestAssets get _stateKey;
    if (_collections isEqualType [] && {count _collections >= 6}) then {
        private _objects = _collections select 0;
        private _groups = _collections select 1;
        private _triggers = _collections select 2;
        private _logics = _collections select 4;
        private _markers = _collections select 5;

        {
            if (!isNull _x && {!(_x getVariable ["RPG_keepAfterQuest", false])}) then {
                [_x] call RPG_fnc_removeInteractionMarker;
                deleteVehicle _x;
            };
        } forEach _objects;
        {
            if (!isNull _x) then {
                deleteVehicle _x;
            };
        } forEach _triggers;
        {
            if (!isNull _x) then {
                deleteVehicle _x;
            };
        } forEach _logics;
        {
            private _group = _x;
            if (!isNull _group) then {
                {deleteVehicle _x} forEach (units _group select {!(_x getVariable ["RPG_keepAfterQuest", false])});
                deleteGroup _group;
            };
        } forEach _groups;
        {
            if (_x isEqualType "" && {_x isNotEqualTo ""}) then {
                deleteMarker _x;
            };
        } forEach _markers;
    };

    RPG_runtimeQuestAssets deleteAt _stateKey;
    RPG_questSetEnemies deleteAt _stateKey;
    RPG_questSpawnSetStates deleteAt _stateKey;
    RPG_savedSpawnSetStates deleteAt _stateKey;
} forEach _assetKeys;

{
    RPG_questSpawnSetStates deleteAt _x;
    RPG_savedSpawnSetStates deleteAt _x;
} forEach _spawnStateKeys;

if (_keptKeys isNotEqualTo []) then {[_questId, true] call RPG_fnc_pauseQuestTriggers};

diag_log format ["[RPG] Cleaned up assets for quest '%1' %2.", _questId, _spawnSetId];
[] call RPG_fnc_markCampaignDirty;
[true, _questId]
