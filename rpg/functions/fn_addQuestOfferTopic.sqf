// Server: explicitly attaches one quest to one object as a dialogue topic.
// This does not discover or offer arbitrary available quests; the quest ID and
// NPC are chosen by the quest author.
//   [_npc, _questId, _label, _condition] call RPG_fnc_addQuestOfferTopic
// _condition is optional [_npc, _player, _questId] -> bool.
params [
    ["_npc", objNull, [objNull]],
    ["_questId", "", [""]],
    ["_label", "", [""]],
    ["_condition", {true}, [{}]]
];

if (!isServer) exitWith {[false, "Quest offer topics must be registered on the server."]};
if (isNull _npc || {_questId isEqualTo ""}) exitWith {[false, "A quest source and quest ID are required."]};

private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_definitionIndex < 0) exitWith {[false, format ["Unknown quest '%1'.", _questId]]};

private _name = (RPG_questDefinitions select _definitionIndex) select 1;
if (_label isEqualTo "") then {_label = format ["Operation: %1", _name]};

[
    _npc,
    format ["quest:%1", _questId],
    _label,
    {
        params ["_npc", "_player", "_args"];
        _args params ["_questId", "_condition"];
        [_npc, _player, _questId] call RPG_fnc_dialogueQuestOffer;
    },
    [_questId, _condition],
    {
        params ["_npc", "_player", "_args"];
        _args params ["_questId", "_condition"];
        if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "available") exitWith {false};
        [_npc, _player, _questId] call _condition
    }
] call RPG_fnc_addDialogueTopic;

private _sources = missionNamespace getVariable ["RPG_questDialogueSources", []];
if (!(_npc in _sources)) then {
    _sources pushBack _npc;
    missionNamespace setVariable ["RPG_questDialogueSources", _sources];
};

[] call RPG_fnc_refreshQuestOfferMarkers;
[true, _questId]
