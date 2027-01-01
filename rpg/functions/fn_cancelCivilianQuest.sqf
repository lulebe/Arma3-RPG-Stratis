// Server: cancels an active runtime civilian quest before or during setup.
params [["_giver", objNull], ["_questId", ""], ["_reason", "canceled"]];

if (!isServer || {_questId isEqualTo ""}) exitWith {[false, "Invalid civilian quest cancellation."]};

private _state = RPG_questStates getOrDefault [_questId, "available"];
if (_state isNotEqualTo "active") exitWith {
    [false, format ["Civilian quest '%1' is not active.", _questId]]
};

[_giver, _questId] call RPG_fnc_releaseCivilianQuest;

RPG_questCheckpoints deleteAt _questId;
RPG_questParticipants set [_questId, []];
RPG_questStates deleteAt _questId;
RPG_completedQuestIds deleteAt _questId;
private _runtimeDefinitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_runtimeDefinitionIndex >= 0) then {
    RPG_questDefinitions deleteAt _runtimeDefinitionIndex;
};
[_questId] call RPG_fnc_cleanupQuest;
[] call RPG_fnc_markCampaignDirty;
[true, _reason]
