params [
    ["_questId", "", [""]],
    ["_triggerName", "", [""]],
    ["_units", [], [[]]]
];

if (!isServer) exitWith {};
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {};

private _definitionIndex = RPG_questDefinitions findIf { (_x select 0) isEqualTo _questId };
if (_definitionIndex < 0) exitWith {
    diag_log format ["[RPG] Trigger requested unknown quest '%1'.", _questId];
};

{
    private _characterId = [_x] call RPG_fnc_getCharacterId;
    if (_characterId isNotEqualTo "") then {
        private _participants = RPG_questParticipants getOrDefault [_questId, []];
        if !(_characterId in _participants) then {
            _participants pushBack _characterId;
            RPG_questParticipants set [_questId, _participants];
        };
    };
} forEach _units;

private _spawnSets = (RPG_questDefinitions select _definitionIndex) select 8;
{
    _x params ["_spawnSetId", "_layerName", "_configuredTrigger"];
    if (_configuredTrigger isEqualTo _triggerName) then {
        [_questId, _spawnSetId] call RPG_fnc_spawnQuestSet;
    };
} forEach _spawnSets;
[] call RPG_fnc_markCampaignDirty;
