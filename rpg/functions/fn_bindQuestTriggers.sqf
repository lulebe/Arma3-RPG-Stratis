params [["_questId", ""]];

if (!isServer) exitWith {[false, "Quest triggers can only be bound on the server."]};

private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_definitionIndex < 0) exitWith {[false, format ["Unknown quest '%1'.", _questId]]};

private _spawnSets = (RPG_questDefinitions select _definitionIndex) select 8;
private _triggerNames = [];
{
    private _triggerName = _x select 2;
    // World layers spawn only through the copy in fn_updateWorldSets: the Eden trigger can fire at
    // mission start with nobody inside.
    if (!(_triggerName in ["", "manual"]) && {(_x param [3, []]) isEqualTo []} && {!(_triggerName in _triggerNames)}) then {
        _triggerNames pushBack _triggerName;
    };
} forEach _spawnSets;

private _missingTrigger = "";
{
    private _triggerName = _x;
    private _trigger = missionNamespace getVariable [_triggerName, objNull];
    if (isNull _trigger) exitWith {
        _missingTrigger = _triggerName;
    };

    private _statements = triggerStatements _trigger;
    _trigger setTriggerStatements [
        _statements select 0,
        format ["%1 ['%2', '%3', thisList] call RPG_fnc_activateQuestTrigger;", _statements select 1, _questId, _triggerName],
        _statements select 2
    ];
} forEach _triggerNames;

if (_missingTrigger isNotEqualTo "") exitWith {
    [false, _missingTrigger]
};
[true, ""]
