// Server: adds (or replaces) a dialogue topic on an NPC. The NPC gets a "Talk"
// interaction; talking always starts with a menu of the topics whose condition
// currently holds. Topics are not saved: register them from the quest's init.sqf.
//   _topicId   : unique per NPC.
//   _label     : text of the menu entry.
//   _handler   : scheduled code run as [_npc, _player, _args] once the player
//                picks the topic. It drives the conversation with
//                RPG_fnc_dialogueSay / dialogueAsk / endDialogue. Returning
//                brings the player back to the topic menu.
//   _args      : anything; handed to the handler and the condition.
//   _condition : optional code [_npc, _player, _args] -> bool; false hides the topic.
//   _questId   : optional quest ID for automatic quest-sphere behavior.
params [
    ["_npc", objNull, [objNull]],
    ["_topicId", "", [""]],
    ["_label", "", [""]],
    ["_handler", {}, [{}]],
    ["_args", []],
    ["_condition", {true}, [{}]],
    ["_questId", "", [""]]
];

if (!isServer || {isNull _npc} || {_topicId isEqualTo ""}) exitWith {false};

private _registeredTopicId = _topicId;
if (_questId isNotEqualTo "") then {
    if (isNil "RPG_questDefinitions") exitWith {false};
    private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
    if (_definitionIndex < 0) exitWith {false};
    _registeredTopicId = format ["questdialogue:%1:%2", _questId, _topicId];
};

private _topics = (_npc getVariable ["RPG_dialogueTopics", []]) select {(_x select 0) isNotEqualTo _registeredTopicId};
_topics pushBack [_registeredTopicId, _label, _handler, _args, _condition];
_npc setVariable ["RPG_dialogueTopics", _topics];

if (_questId isNotEqualTo "") then {
    private _sources = missionNamespace getVariable ["RPG_questDialogueSources", []];
    if (!(_npc in _sources)) then {
        _sources pushBack _npc;
        missionNamespace setVariable ["RPG_questDialogueSources", _sources];
    };
    [] call RPG_fnc_refreshQuestOfferMarkers;
};

[_npc, "talk", "Talk", {
    params ["_npc", "_player"];
    [_npc, _player] call RPG_fnc_startDialogue;
}] call RPG_fnc_addInteractionOption;
true
