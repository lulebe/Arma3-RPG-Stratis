// Server: ends a dialogue immediately: closes the dialogue UI for everyone and
// restores the player and NPC. Safe to call more than once. A topic handler
// calls it to finish the conversation (any code after it still runs, e.g. the NPC
// fleeing; later dialogueAsk calls return "" and dialogueSay shows a plain subtitle).
//   _target    : the player in the dialogue (or the internal session map).
//   _terminate : internal; also kills the dialogue script (used on cancel/abort).
params ["_target", ["_terminate", false]];

if (!isServer) exitWith {};

private _session = if (_target isEqualType objNull) then {
    if (isNull _target) then {0} else {_target getVariable ["RPG_dialogueSession", 0]}
} else {
    _target
};
if !(_session isEqualType createHashMap) exitWith {};
if (_session get "ended") exitWith {};
_session set ["ended", true];

private _player = _session get "player";
private _npc = _session get "npc";
["close", [_player]] call RPG_fnc_dialogueBroadcast;
if (!isNull _player) then {
    [_player, false] call RPG_fnc_protectDialogueUnit;
    _player setVariable ["RPG_dialogueSession", nil];
};
if (!isNull _npc) then {
    [_npc, 0] remoteExecCall ["RPG_fnc_animateTalking", 0];
    [_npc, false] call RPG_fnc_protectDialogueUnit;
    _npc setVariable ["RPG_dialogueSession", nil];
};

if (_terminate) then {
    private _thread = _session getOrDefault ["thread", scriptNull];
    if (!isNull _thread && {!scriptDone _thread}) then {
        terminate _thread;
    };
};
