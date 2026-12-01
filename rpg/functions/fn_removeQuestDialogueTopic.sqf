// Server: removes one quest-specific dialogue topic from a source.
params [
    ["_source", objNull, [objNull]],
    ["_questId", "", [""]],
    ["_topicId", "", [""]]
];

if (!isServer || {isNull _source}) exitWith {false};
private _storedTopicId = format ["questdialogue:%1:%2", _questId, _topicId];
[_source, _storedTopicId] call RPG_fnc_removeDialogueTopic;
[] call RPG_fnc_refreshQuestOfferMarkers;
true
