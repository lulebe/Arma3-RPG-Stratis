params [
    ["_operation", "", [""]],
    ["_result", [], [[]]]
];

if (!hasInterface) exitWith {};
if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
if (count _result < 2) exitWith {
    diag_log "[RPG] Ignored malformed money change response.";
};

if (_result select 0) then {
    systemChat format [
        "Money %1. New balance: %2.",
        if (_operation isEqualTo "add") then {"added"} else {"removed"},
        _result select 1
    ];
} else {
    systemChat format ["Money change failed: %1", _result select 1];
};
