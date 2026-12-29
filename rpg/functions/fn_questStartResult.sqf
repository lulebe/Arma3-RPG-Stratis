params [["_questId", ""], ["_result", []]];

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
    ["OPERATION ACCEPTED", _questName, "rpg\ui\images\page_quests_ca.paa"] call RPG_fnc_showNotice;
} else {
    [
        "OPERATION NOT STARTED", _result select 1, "rpg\ui\images\state_failed_ca.paa", [0.92, 0.42, 0.34, 1]
    ] call RPG_fnc_showNotice;
};
