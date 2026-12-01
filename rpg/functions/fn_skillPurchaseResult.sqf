params [["_result", [], [[]]]];

if (!hasInterface) exitWith {};
if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
if (count _result < 2) exitWith {
    diag_log "[RPG] Ignored malformed skill purchase response.";
};

if (_result select 0) then {
    private _skillName = RPG_skillNames getOrDefault [_result param [2, ""], "Skill"];
    ["TaskSucceeded", ["", format ["Skill learned: %1 (rank %2)", _skillName, _result select 1]]] call BIS_fnc_showNotification;
} else {
    systemChat format ["Training failed: %1", _result select 1];
};

private _display = uiNamespace getVariable ["RPG_display", displayNull];
if !(isNull _display) then {
    private _skillList = _display displayCtrl 8563;
    ["skill", [_skillList, lbCurSel _skillList], 8565] call RPG_fnc_selectRpgRecord;
};
