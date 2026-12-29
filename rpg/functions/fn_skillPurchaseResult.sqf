params [["_result", []]];

if (!hasInterface) exitWith {};
if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
if (count _result < 2) exitWith {
    diag_log "[RPG] Ignored malformed skill purchase response.";
};

if (_result select 0) then {
    private _skillId = _result param [2, ""];
    [
        "SKILL LEARNED",
        format ["%1, rank %2", RPG_skillNames getOrDefault [_skillId, "Skill"], _result select 1],
        RPG_skillIcons getOrDefault [_skillId, "rpg\ui\images\skill_other_ca.paa"],
        [0.8, 0.62, 0.95, 1],
        "TaskSucceeded"
    ] call RPG_fnc_showNotice;
} else {
    [
        "NO TRAINING", _result select 1, "rpg\ui\images\state_failed_ca.paa", [0.92, 0.42, 0.34, 1]
    ] call RPG_fnc_showNotice;
};

private _display = uiNamespace getVariable ["RPG_display", displayNull];
if !(isNull _display) then {
    private _skillList = _display displayCtrl 8650;
    ["skill", [_skillList, lbCurSel _skillList]] call RPG_fnc_selectRpgRecord;
};
