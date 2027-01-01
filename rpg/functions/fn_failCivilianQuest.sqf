// Server: fails a runtime civilian quest and returns the giver to ambient behavior.
params [["_giver", objNull], ["_questId", ""], ["_reason", "quest failed"]];

if (!isServer || {_questId isEqualTo ""}) exitWith {[false, "Invalid civilian quest failure."]};
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, format ["Civilian quest '%1' is not active.", _questId]]
};

[_giver, _questId] call RPG_fnc_releaseCivilianQuest;

private _result = [_questId] call RPG_fnc_failQuest;
[] call RPG_fnc_markCampaignDirty;
diag_log format ["[RPG] Civilian quest '%1' failed: %2.", _questId, _reason];
_result
