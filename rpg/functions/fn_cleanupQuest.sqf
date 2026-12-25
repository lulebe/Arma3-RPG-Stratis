params [["_questId", ""]];

if (!isServer) exitWith {[false, "Quest assets can only be cleaned up by the server."]};
if (_questId isEqualTo "") exitWith {[false, "A quest id is required."]};

private _prefix = format ["%1:", _questId];
private _assetKeys = (keys RPG_runtimeQuestAssets) select {
    (_x find _prefix) isEqualTo 0
};
private _spawnStateKeys = [];
{
    if ((_x find _prefix) isEqualTo 0 && {!(_x in _spawnStateKeys)}) then {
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
            if (!isNull _x) then {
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
                {deleteVehicle _x} forEach units _group;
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
    RPG_questSpawnSetStates deleteAt _stateKey;
    RPG_savedSpawnSetStates deleteAt _stateKey;
} forEach _assetKeys;

{
    RPG_questSpawnSetStates deleteAt _x;
    RPG_savedSpawnSetStates deleteAt _x;
} forEach _spawnStateKeys;

diag_log format ["[RPG] Cleaned up assets for quest '%1'.", _questId];
[] call RPG_fnc_markCampaignDirty;
[true, _questId]
