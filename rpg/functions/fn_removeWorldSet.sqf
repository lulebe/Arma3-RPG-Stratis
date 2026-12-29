// Server, internal: removes a world layer that no player is near. What was killed, destroyed or
// taken stays gone when the layer spawns again; the rest returns to its place in Eden.
params [["_questId", ""], ["_spawnSetId", ""]];

if (!isServer) exitWith {};
// In one go, so that a unit cannot die or be used halfway through.
if (canSuspend) exitWith {
    private _arguments = _this;
    isNil {_arguments call RPG_fnc_removeWorldSet};
};

private _stateKey = format ["%1:%2", _questId, _spawnSetId];
private _assets = RPG_runtimeQuestAssets getOrDefault [_stateKey, []];
if (_assets isEqualTo []) exitWith {};

private _objectIds = _assets param [6, []];
private _losses = RPG_worldSetLosses getOrDefault [_stateKey, []];
private _objectsToDelete = [];
{
    private _object = _x;
    private _isLost = isNull _object || {
        if (_object isKindOf "CAManBase") then {!alive _object} else {damage _object >= 1}
    };
    // A vehicle that was driven away and has no AI crew belongs to the players now.
    private _isTaken =
        !_isLost &&
        {_object isKindOf "LandVehicle" || {_object isKindOf "Air"} || {_object isKindOf "Ship"}} &&
        {((crew _object) findIf {alive _x && {!isPlayer _x}}) < 0} &&
        {(_object distance2D (_object getVariable ["RPG_worldPosition", getPosWorld _object])) > 100};

    if (_isLost || {_isTaken}) then {_losses pushBackUnique (_objectIds param [_forEachIndex, -1])};
    if (!_isTaken) then {_objectsToDelete pushBack _object};
} forEach (_assets select 0);
RPG_worldSetLosses set [_stateKey, _losses];
_assets set [0, _objectsToDelete];

private _isCleared = (RPG_questSpawnSetStates getOrDefault [_stateKey, ""]) isEqualTo "cleared";
[_questId, _spawnSetId] call RPG_fnc_cleanupQuest;
if (_isCleared && {([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "completed"}) then {
    RPG_questSpawnSetStates set [_stateKey, "cleared"];
};
