// Server, scheduled: runs a branching conversation from a list of nodes. Normally not called
// directly: pass the nodes instead of a handler to addQuestDialogueTopic / addDialogueTopic.
//   _nodes : [[nodeId, lines, answers, code], ...]; the first node starts the conversation.
//     lines   : what the NPC says: one text, or a list of texts and [text, sound, duration].
//     answers : [[label, nextNodeId, condition], ...]; condition is optional code that hides
//               the answer when false. A next node of "" ends the conversation, "__menu"
//               goes back to the NPC's topic menu.
//     code    : optional. With answers it runs before they are shown. Without answers
//               the conversation is closed first, so it may complete the quest or spawn layers.
//   Condition and code are called as [_npc, _player, _args].
params [["_npc", objNull], ["_player", objNull], ["_nodes", []], ["_args", []]];

private _nodeId = (_nodes param [0, []]) param [0, ""];
while {true} do {
    // Returning brings the player back to the topic menu (RPG_fnc_startDialogue).
    if (_nodeId isEqualTo "__menu") exitWith {};
    private _nodeIndex = _nodes findIf {(_x select 0) isEqualTo _nodeId};
    if (_nodeIndex < 0) exitWith {
        [_player] call RPG_fnc_endDialogue;
    };
    (_nodes select _nodeIndex) params ["", ["_lines", []], ["_answers", []], ["_code", {}]];

    if (_lines isEqualType "") then {_lines = [_lines]};
    {
        private _line = if (_x isEqualType "") then {[_x]} else {_x};
        ([_npc] + _line) call RPG_fnc_dialogueSay;
    } forEach _lines;

    if (_answers isEqualTo []) exitWith {
        [_player] call RPG_fnc_endDialogue;
        [_npc, _player, _args] call _code;
    };
    [_npc, _player, _args] call _code;

    private _options = [];
    {
        _x params ["_label", "", ["_condition", {true}]];
        if (([_npc, _player, _args] call _condition) isEqualTo true) then {
            _options pushBack [str _forEachIndex, _label];
        };
    } forEach _answers;
    if (_options isEqualTo []) exitWith {
        [_player] call RPG_fnc_endDialogue;
    };

    private _picked = [_player, _options] call RPG_fnc_dialogueAsk;
    if (_picked isEqualTo "") exitWith {};
    _nodeId = (_answers select (parseNumber _picked)) param [1, ""];
};
