// Server, scheduled: the standard "offer a quest" dialogue path (briefing line,
// accept / decline). registerQuestGiver uses it as a topic handler.
//   [_npc, _player, _questId] call RPG_fnc_dialogueQuestOffer
params [
    ["_npc", objNull, [objNull]],
    ["_player", objNull, [objNull]],
    ["_questId", "", [""]]
];

private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_definitionIndex < 0) exitWith {};
private _definition = RPG_questDefinitions select _definitionIndex;
private _briefing = _definition param [10, ""];

if (_briefing isNotEqualTo "") then {
    [_npc, _briefing] call RPG_fnc_dialogueSay;
};

private _picked = [
    _player,
    [["accept", format ["Accept: %1", _definition select 1]], ["decline", "Not now."]],
    "Will you take this on?"
] call RPG_fnc_dialogueAsk;
if (_picked isNotEqualTo "accept") exitWith {};

private _result = [_questId, _player] call RPG_fnc_startQuest;
if (_result select 0) then {
    [_player] call RPG_fnc_endDialogue;
};
if (local _player) then {
    [_questId, _result] call RPG_fnc_questStartResult;
} else {
    [_questId, _result] remoteExecCall ["RPG_fnc_questStartResult", _player];
};
