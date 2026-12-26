// Server: explicitly attaches one quest to one object as a dialogue topic.
// This does not discover or offer arbitrary available quests; the quest ID and
// source is chosen by the quest author.
//   [_source, _questId, _label, _allowDecline] call RPG_fnc_addQuestOfferTopic
// Quest code must add/remove this topic when it is appropriate.
params [["_source", objNull], ["_questId", ""], ["_label", ""], ["_allowDecline", true]];

if (!isServer) exitWith {[false, "Quest offer topics must be registered on the server."]};
if (isNull _source || {_questId isEqualTo ""}) exitWith {[false, "A quest source and quest ID are required."]};

private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_definitionIndex < 0) exitWith {[false, format ["Unknown quest '%1'.", _questId]]};
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "available") exitWith {
    [false, format ["Quest '%1' is no longer available.", _questId]]
};

private _name = (RPG_questDefinitions select _definitionIndex) select 1;
if (_label isEqualTo "") then {_label = format ["Operation: %1", _name]};

[
    _source,
    format ["quest:%1", _questId],
    _label,
    {
        params ["_source", "_player", "_args"];
        _args params ["_questId", "_allowDecline"];
        [_source, _player, _questId, _allowDecline] call RPG_fnc_dialogueQuestOffer;
    },
    [_questId, _allowDecline],
    {
        params ["", "", "_args"];
        (RPG_questStates getOrDefault [_args select 0, "available"]) isEqualTo "available"
    }
] call RPG_fnc_addDialogueTopic;

private _sources = missionNamespace getVariable ["RPG_questDialogueSources", []];
if (!(_source in _sources)) then {
    _sources pushBack _source;
    missionNamespace setVariable ["RPG_questDialogueSources", _sources];
};

[true, _questId]
