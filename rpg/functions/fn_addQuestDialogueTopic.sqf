// Server: attaches quest-specific dialogue to an NPC or other object.
// The sphere appears automatically while at least one player satisfies the
// condition. This covers offer, in-progress, and final quest dialogue.
//   [_source, _questId, _topicId, _label, _handler, _args, _condition]
//       call RPG_fnc_addQuestDialogueTopic
params [
    ["_source", objNull, [objNull]],
    ["_questId", "", [""]],
    ["_topicId", "", [""]],
    ["_label", "", [""]],
    ["_handler", {}, [{}]],
    ["_args", []],
    ["_condition", {true}, [{}]]
];

if (!isServer) exitWith {[false, "Quest dialogue topics must be registered on the server."]};
if (isNull _source) exitWith {[false, "A dialogue source is required."]};
if (_questId isEqualTo "") exitWith {[false, "A quest ID is required."]};
if (_topicId isEqualTo "") exitWith {[false, "A topic ID is required."]};

private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_definitionIndex < 0) exitWith {[false, format ["Unknown quest '%1'.", _questId]]};

private _storedTopicId = format ["questdialogue:%1:%2", _questId, _topicId];
[_source, _storedTopicId, _label, _handler, _args, _condition] call RPG_fnc_addDialogueTopic;

private _sources = missionNamespace getVariable ["RPG_questDialogueSources", []];
if (!(_source in _sources)) then {
    _sources pushBack _source;
    missionNamespace setVariable ["RPG_questDialogueSources", _sources];
};

[] call RPG_fnc_refreshQuestOfferMarkers;
[true, _storedTopicId]
