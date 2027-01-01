params [["_questId", ""], ["_starter", objNull]];

if (!isServer) exitWith {
    [false, "Quest starts must be requested on the server."]
};
// Set by RPG_fnc_initQuestSystem once all NPCs exist and the running quests are restored.
if (isNil "RPG_questsReady") exitWith {
    [false, "The mission is still starting. Try again in a moment."]
};

private _definitionIndex = RPG_questDefinitions findIf { (_x select 0) isEqualTo _questId };
if (_definitionIndex < 0) exitWith {
    [false, format ["Unknown quest '%1'.", _questId]]
};

private _definition = RPG_questDefinitions select _definitionIndex;
_definition params ["_id", "_name", "_requirements", "_minProgress", "_progressReward", "_xpReward", "_moneyReward", "_scriptPath", "_spawnSets", "_resumePath"];

private _state = RPG_questStates getOrDefault [_id, "available"];
if (_state isNotEqualTo "available") exitWith {
    [false, format ["Quest '%1' is already %2.", _name, _state]]
};

private _missingRequirement = _requirements findIf {
    (RPG_completedQuestIds getOrDefault [_x, false]) isNotEqualTo true
};
if (_missingRequirement >= 0) exitWith {
    [false, format ["Quest '%1' has an incomplete prerequisite: '%2'.", _name, _requirements select _missingRequirement]]
};

if (RPG_campaignProgress < _minProgress) exitWith {
    [false, format ["Quest '%1' requires campaign progress %2.", _name, _minProgress]]
};

RPG_questStates set [_id, "active"];
diag_log format ["[RPG] Starting quest '%1' (%2).", _id, _name];

private _participants = RPG_questParticipants getOrDefault [_id, []];
private _starterUnit = objNull;
private _callerOwner = remoteExecutedOwner;
if (!isNull _starter) then {
    _starterUnit = _starter;
} else {
    if (_callerOwner > 0) then {
        private _callerIndex = allPlayers findIf {owner _x isEqualTo _callerOwner};
        if (_callerIndex >= 0) then {
            _starterUnit = allPlayers select _callerIndex;
        };
    };
};
if (!isNull _starterUnit) then {
    private _characterId = [_starterUnit] call RPG_fnc_getCharacterId;
    if (_characterId isNotEqualTo "" && {!(_characterId in _participants)}) then {
        _participants pushBack _characterId;
    };
};
RPG_questParticipants set [_id, _participants];

private _initialSpawnFailed = false;
{
    _x params ["_spawnSetId", "_layerName", "_triggerName"];
    if (_triggerName isEqualTo "") then {
        private _spawnResult = [_id, _spawnSetId] call RPG_fnc_spawnQuestSet;
        if !(_spawnResult select 0) then {
            _initialSpawnFailed = true;
        };
    };
    if (_initialSpawnFailed) exitWith {};
} forEach _spawnSets;

if (_initialSpawnFailed) exitWith {
    [_id] call RPG_fnc_cleanupQuest;
    RPG_questCheckpoints deleteAt _id;
    RPG_questParticipants set [_id, []];
    RPG_questStates deleteAt _id;
    [] call RPG_fnc_markCampaignDirty;
    [false, format ["Quest '%1' could not start one of its initial spawn sets.", _name]]
};

[_id, false] call RPG_fnc_pauseQuestTriggers;
private _bindResult = [_id] call RPG_fnc_bindQuestTriggers;
if !(_bindResult select 0) exitWith {
    [_id] call RPG_fnc_cleanupQuest;
    RPG_questCheckpoints deleteAt _id;
    RPG_questParticipants set [_id, []];
    RPG_questStates deleteAt _id;
    [] call RPG_fnc_markCampaignDirty;
    [false, format ["Quest '%1' could not bind trigger '%2'.", _name, _bindResult select 1]]
};

// The quest may have started without its giver, so take the offer back everywhere.
private _offerId = format ["quest:%1", _id];
{
    if (((_x getVariable ["RPG_dialogueTopics", []]) findIf {(_x select 0) isEqualTo _offerId}) >= 0) then {
        [_x, _offerId] call RPG_fnc_removeDialogueTopic;
    };
} forEach (RPG_questDialogueSources select {!isNull _x});

[_id] call RPG_fnc_runQuestSteps;
[] call RPG_fnc_markCampaignDirty;
// The setup of a civilian errand can still fail, so RPG_fnc_startCivilianQuest announces it.
if ((_id find "civilian_") isNotEqualTo 0) then {[_id, "active", _name] call RPG_fnc_announceQuest};
[true, format ["Quest '%1' started.", _name]]
