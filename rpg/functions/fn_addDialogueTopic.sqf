// Server: adds (or replaces) a dialogue topic on an object. The object gets an
// "Interact" interaction; use starts a menu of the topics whose condition
// currently holds. Topics are not saved: register them from the quest's init.sqf.
//   _topicId   : unique per NPC.
//   _label     : text of the menu entry. With "" the NPC starts with this topic at once, without a menu. The
//                handler must then be code that ends the conversation or removes the topic.
//   _handler   : scheduled code run as [_npc, _player, _args] once the player
//                picks the topic. It drives the conversation with
//                RPG_fnc_dialogueSay / dialogueAsk / endDialogue. Returning
//                brings the player back to the topic menu. Instead of code, a list of
//                nodes for a branching conversation: see RPG_fnc_dialogueTree.
//   _args      : anything; handed to the handler and the condition.
//   _condition : optional code [_npc, _player, _args] -> bool; false hides the topic.
//   _questId   : optional quest ID for automatic quest-sphere behavior.
params [["_npc", objNull], ["_topicId", ""], ["_label", ""], ["_handler", {}], ["_args", []], ["_condition", {true}], ["_questId", ""]];

if (!isServer || {isNull _npc} || {_topicId isEqualTo ""}) exitWith {false};

if (_handler isEqualType []) then {
    // Report typos now instead of when a player reaches the answer.
    private _nodeIds = _handler apply {_x select 0};
    {
        _x params ["_nodeId", "", ["_answers", []]];
        {
            private _nextId = _x param [1, ""];
            if !(_nextId in (_nodeIds + ["", "__menu"])) then {
                diag_log format ["[RPG] Dialogue '%1', node '%2': unknown next node '%3'.", _topicId, _nodeId, _nextId];
            };
        } forEach _answers;
    } forEach _handler;
};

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
};

[_npc, "interact", "Interact", {
    params ["_npc", "_player"];
    [_npc, _player] call RPG_fnc_startDialogue;
}] call RPG_fnc_addInteractionOption;
true
