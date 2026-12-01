// Server: a character speaks one line, shown to every player and heard by everyone
// nearby when a voice file is given. Inside a dialogue the line also appears in the
// dialogue window of the player in the conversation; outside one it is a plain
// subtitle (e.g. "Not yet, finish the task first!").
//   _speaker  : the NPC (or player) speaking.
//   _text     : the line.
//   _sound    : optional, path from RPG_fnc_questAudio ("" for none).
//   _duration : seconds the line stays up before the script continues; -1 derives
//               it from the text length. Set it to the voice file's length when
//               a sound is given.
// Scheduled code waits for the duration; called unscheduled it only displays.
params [
    ["_speaker", objNull, [objNull]],
    ["_text", "", [""]],
    ["_sound", "", [""]],
    ["_duration", -1, [0]]
];

if (!isServer || {isNull _speaker} || {_text isEqualTo ""}) exitWith {};

if (_duration < 0) then {
    _duration = RPG_dialogueMinSeconds max (count _text * RPG_dialogueSecondsPerCharacter);
};

private _session = _speaker getVariable ["RPG_dialogueSession", 0];
private _initiator = if (_session isEqualType createHashMap) then {_session get "player"} else {objNull};

["line", [_initiator, _speaker, [_speaker] call RPG_fnc_getDialogueName, _text, _sound, _duration]] call RPG_fnc_dialogueBroadcast;

if (canSuspend) then {
    sleep _duration;
};
