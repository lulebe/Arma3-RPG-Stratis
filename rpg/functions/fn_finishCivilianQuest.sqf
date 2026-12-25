// Server: completes a runtime civilian quest and restores the giver to ambient behavior.
params [["_giver", objNull], ["_questId", ""], ["_player", objNull]];

if (!isServer || {isNull _giver} || {_questId isEqualTo ""}) exitWith {[false, "Invalid civilian quest completion."]};
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, format ["Civilian quest '%1' is not active.", _questId]]
};

private _taskId = format ["task:%1", _questId];
private _task = RPG_taskRecords getOrDefault [_taskId, []];
if (_task isNotEqualTo []) then {
    [_taskId, _task select 0, _task select 1, "succeeded", _task select 3, _task select 4, _task select 5] call RPG_fnc_setTask;
};

[_giver, _questId, "status"] call RPG_fnc_removeQuestDialogueTopic;
[_giver, _questId, "bag-return"] call RPG_fnc_removeQuestDialogueTopic;
[_giver, _questId, "cancel"] call RPG_fnc_removeQuestDialogueTopic;

private _target = _giver getVariable ["RPG_civilianQuestTarget", objNull];
if (!isNull _target) then {
    [_target, "civilianquest:bag"] call RPG_fnc_removeInteractionOption;
    [_target, "civilianquest:scout"] call RPG_fnc_removeInteractionOption;
    [_target, "civilianquest:message"] call RPG_fnc_removeDialogueTopic;
    [_target] call RPG_fnc_removeInteractionMarker;
};
_giver setVariable ["RPG_civilianQuestTarget", objNull];

[_giver] call RPG_fnc_endCivilianPersistence;
_giver setVariable ["RPG_civilianQuestActive", false];
_giver setVariable ["RPG_civilianQuestActiveId", ""];
_giver setVariable ["RPG_civilianQuestNextOffer", time + RPG_civilianQuestCompleteCooldownSeconds];

private _name = "Civilian errand";
private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_definitionIndex >= 0) then {
    _name = (RPG_questDefinitions select _definitionIndex) select 1;
};
private _journalId = format ["civilian:%1", _questId];
[_journalId, _name, "Completed a short errand for a local civilian.", "campaign"] call RPG_fnc_addJournalEntry;

private _reputation = RPG_factionReputation getOrDefault ["civilians", 0] + RPG_civilianQuestReputation;
["civilians", _reputation] call RPG_fnc_setFactionReputation;

private _result = [_questId] call RPG_fnc_completeQuest;
[] call RPG_fnc_markCampaignDirty;
_result
