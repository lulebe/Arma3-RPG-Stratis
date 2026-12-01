params [["_questId", "", [""]], ["_starter", objNull, [objNull]]];

if (!isServer) exitWith {
    [false, "Quest starts must be requested on the server."]
};

private _definitionIndex = RPG_questDefinitions findIf { (_x select 0) isEqualTo _questId };
if (_definitionIndex < 0) exitWith {
    [false, format ["Unknown quest '%1'.", _questId]]
};

private _definition = RPG_questDefinitions select _definitionIndex;
_definition params [
    "_id",
    "_name",
    "_requirements",
    "_minProgress",
    "_progressReward",
    "_xpReward",
    "_moneyReward",
    "_scriptPath",
    "_spawnSets",
    "_resumePath"
];

private _state = RPG_questStates getOrDefault [_id, "available"];
if (_state in ["active", "completed", "failed", "canceled"]) exitWith {
    [false, format ["Quest '%1' is already %2.", _name, _state]]
};

private _activeQuestCount = 0;
{
    if ((RPG_questStates get _x) isEqualTo "active") then {
        _activeQuestCount = _activeQuestCount + 1;
    };
} forEach (keys RPG_questStates);
if (_activeQuestCount >= RPG_maxActiveQuests) exitWith {
    [false, format ["The active quest limit (%1) has been reached.", RPG_maxActiveQuests]]
};

private _missingRequirement = _requirements findIf {
    (RPG_questStates getOrDefault [_x, "available"]) isNotEqualTo "completed"
};
if (_missingRequirement >= 0) exitWith {
    [false, format ["Quest '%1' has an incomplete prerequisite: '%2'.", _name, _requirements select _missingRequirement]]
};

if (RPG_campaignProgress < _minProgress) exitWith {
    [false, format ["Quest '%1' requires campaign progress %2.", _name, _minProgress]]
};

RPG_questStates set [_id, "active"];
[] call RPG_fnc_refreshQuestOfferMarkers;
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
    _x params ["_spawnSetId", "_layerId", "_triggerName"];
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
    RPG_questStates set [_id, "available"];
    [] call RPG_fnc_refreshQuestOfferMarkers;
    [] call RPG_fnc_markCampaignDirty;
    [false, format ["Quest '%1' could not start one of its initial spawn sets.", _name]]
};

private _bindResult = [_id] call RPG_fnc_bindQuestTriggers;
if !(_bindResult select 0) exitWith {
    [_id] call RPG_fnc_cleanupQuest;
    RPG_questCheckpoints deleteAt _id;
    RPG_questParticipants set [_id, []];
    RPG_questStates set [_id, "available"];
    [] call RPG_fnc_refreshQuestOfferMarkers;
    [] call RPG_fnc_markCampaignDirty;
    [false, format ["Quest '%1' could not bind trigger '%2'.", _name, _bindResult select 1]]
};

[] call RPG_fnc_markCampaignDirty;
[true, format ["Quest '%1' started.", _name]]
