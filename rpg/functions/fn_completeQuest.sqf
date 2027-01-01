params [["_questId", ""]];

if (!isServer) exitWith {
    [false, "Quests can only be completed on the server."]
};

private _definitionIndex = RPG_questDefinitions findIf { (_x select 0) isEqualTo _questId };
if (_definitionIndex < 0) exitWith {
    [false, format ["Unknown quest '%1'.", _questId]]
};

if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, format ["Quest '%1' is not active.", _questId]]
};

private _definition = RPG_questDefinitions select _definitionIndex;
private _progressReward = _definition select 4;
private _xpReward = _definition select 5;
private _moneyReward = _definition select 6;
[_questId] call RPG_fnc_stopQuestSteps;
[_questId] call RPG_fnc_cleanupEndedQuest;
RPG_questCheckpoints deleteAt _questId;
RPG_questParticipants set [_questId, []];
if ((_questId find "civilian_") isEqualTo 0) then {
    RPG_questStates deleteAt _questId;
} else {
    RPG_questStates set [_questId, "completed"];
    RPG_completedQuestIds set [_questId, true];
};

[_questId, "succeeded"] call RPG_fnc_closeQuestTasks;

if ((_questId find "civilian_") isEqualTo 0) then {
    private _runtimeDefinitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
    if (_runtimeDefinitionIndex >= 0) then {
        RPG_questDefinitions deleteAt _runtimeDefinitionIndex;
    };
};
RPG_campaignProgress = RPG_campaignProgress + _progressReward;

private _rewardCharacters = [];
{
    private _characterId = [_x] call RPG_fnc_getCharacterId;
    if (_characterId isNotEqualTo "" && {!(_characterId in _rewardCharacters)}) then {
        _rewardCharacters pushBack _characterId;
    };
} forEach allPlayers;

{
    private _characterId = _x;
    if (_xpReward > 0) then {
        [_characterId, _xpReward] call RPG_fnc_awardExperience;
    };
    if (_moneyReward > 0) then {
        [_characterId, [_questId, _moneyReward, _characterId] call RPG_fnc_getQuestMoney] call RPG_fnc_adjustMoney;
    };
} forEach _rewardCharacters;

diag_log format [
    "[RPG] Completed quest '%1'; campaign progress is now %2.",
    _questId,
    RPG_campaignProgress
];

[] call RPG_fnc_markCampaignDirty;
[_questId, "completed", _definition select 1, _xpReward, _moneyReward] call RPG_fnc_announceQuest;
[true, format ["Quest '%1' completed.", _questId]]
