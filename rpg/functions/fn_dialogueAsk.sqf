// Server, scheduled: lets the player in a dialogue pick one answer. Everyone sees
// the answer that was chosen. Returns the chosen option's ID, or "" when the
// dialogue ended or was cancelled (handle "" by simply exiting your handler).
//   _player  : the player in the dialogue (second handler parameter).
//   _options : [[id, label, enabled, tooltip], ...]; enabled (default true) greys
//              the entry out and makes it unselectable, tooltip is optional.
//   _prompt  : optional line shown above the options (e.g. the question).
// Include [] call RPG_fnc_dialogueEndOption in the options to let the player end the
// dialogue; picking it ends the dialogue and this function returns "".
params [
    ["_player", objNull, [objNull]],
    ["_options", [], [[]]],
    ["_prompt", "", [""]]
];

private _session = _player getVariable ["RPG_dialogueSession", 0];
if !(_session isEqualType createHashMap) exitWith {""};

private _normalized = [];
{
    _x params ["_id", "_label", ["_enabled", true], ["_tooltip", ""]];
    _normalized pushBack [_id, _label, _enabled, _tooltip];
} forEach _options;
if (_normalized isEqualTo []) exitWith {""};

_session deleteAt "answer";
_session set ["options", _normalized];
_session set ["prompt", _prompt];
["choices", [_player, _prompt, _normalized]] call RPG_fnc_dialogueBroadcast;

waitUntil {
    sleep 0.1;
    (_session get "ended") || {(_session getOrDefault ["answer", ""]) isNotEqualTo ""}
};
if (_session get "ended") exitWith {""};

private _answer = _session get "answer";
_session set ["options", []];
private _index = _normalized findIf {(_x select 0) isEqualTo _answer};
["answer", [_player, (_normalized select _index) select 1]] call RPG_fnc_dialogueBroadcast;
if (_answer isEqualTo "__end") exitWith {
    [_session] call RPG_fnc_endDialogue;
    ""
};
_answer
