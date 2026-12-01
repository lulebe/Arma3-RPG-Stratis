params [
    ["_questId", "", [""]],
    ["_result", [], [[]]]
];

if (!hasInterface) exitWith {};
if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
if (count _result < 2) exitWith {
    diag_log "[RPG] Ignored malformed quest start response.";
};

if (_result select 0) then {
    private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
    private _questName = if (_definitionIndex < 0) then {
        _questId
    } else {
        (RPG_questDefinitions select _definitionIndex) select 1
    };
    systemChat format ["Operation accepted: %1.", _questName];
} else {
    systemChat format ["Could not start operation: %1", _result select 1];
};
