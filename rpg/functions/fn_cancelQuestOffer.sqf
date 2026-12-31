// Server: records a player cancelling an offered quest.
// This is final campaign state, not a failure. Layers that init.sqf spawned for the offer are removed.
//   [_questId, _player] call RPG_fnc_cancelQuestOffer
params [["_questId", ""], ["_player", objNull]];

if (!isServer) exitWith {[false, "Canceled quest offers must be recorded by the server."]};
if (_questId isEqualTo "") exitWith {[false, "A quest ID is required."]};

private _state = RPG_questStates getOrDefault [_questId, "available"];
if (_state isNotEqualTo "available") exitWith {
    [false, format ["Quest '%1' cannot be canceled from state '%2'.", _questId, _state]]
};

if ((_questId find "civilian_") isEqualTo 0) then {
    RPG_questStates deleteAt _questId;
} else {
    RPG_questStates set [_questId, "canceled"];
};
[_questId] call RPG_fnc_cleanupEndedQuest;
[_questId] call RPG_fnc_removeQuestTopics;
RPG_questCheckpoints deleteAt _questId;
RPG_questParticipants set [_questId, []];
RPG_completedQuestIds deleteAt _questId;

[_questId, "canceled"] call RPG_fnc_closeQuestTasks;

if ((_questId find "civilian_") isEqualTo 0) then {
    private _runtimeDefinitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
    if (_runtimeDefinitionIndex >= 0) then {
        RPG_questDefinitions deleteAt _runtimeDefinitionIndex;
    };
};

private _characterId = "";
if (!isNull _player) then {_characterId = [_player] call RPG_fnc_getCharacterId};
diag_log format [
    "[RPG] Quest offer '%1' was canceled by player '%2'.",
    _questId,
    _characterId
];
[] call RPG_fnc_markCampaignDirty;
[true, "canceled"]
