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
//   _soundSource : optional object the voice plays from, for a speaker who is out of earshot.
// Scheduled code waits for the duration; called unscheduled it only displays.
// The player in the conversation can cut that wait short with the window's Skip button,
// which also stops the voice.
params [["_speaker", objNull], ["_text", ""], ["_sound", ""], ["_duration", -1], ["_soundSource", objNull]];
if (isNull _soundSource) then {_soundSource = _speaker};

if (!isServer || {isNull _speaker} || {_text isEqualTo ""}) exitWith {};

if (_duration < 0) then {
    _duration = RPG_dialogueMinSeconds max (count _text * RPG_dialogueSecondsPerCharacter);
};

private _session = _speaker getVariable ["RPG_dialogueSession", 0];
private _initiator = if (_session isEqualType createHashMap) then {_session get "player"} else {objNull};

// Numbers the line, so that a late click on Skip cannot cut off the line after it. 0: nothing to skip.
private _lineId = 0;
if (!isNull _initiator && {canSuspend}) then {
    _lineId = (_session getOrDefault ["line", 0]) + 1;
    _session set ["line", _lineId];
};

["line", [_initiator, _speaker, [_speaker] call RPG_fnc_getDialogueName, _text, _sound, _duration, _soundSource, _lineId]] call RPG_fnc_dialogueBroadcast;
[_speaker, _duration] remoteExecCall ["RPG_fnc_animateTalking", 0];

if (!canSuspend) exitWith {};
if (_lineId isEqualTo 0) exitWith {sleep _duration};

private _endTime = time + _duration;
waitUntil {
    sleep 0.05;
    time >= _endTime || {(_session getOrDefault ["skip", 0]) isEqualTo _lineId}
};
if ((_session getOrDefault ["skip", 0]) isEqualTo _lineId) then {
    ["skip", [_initiator, _speaker, _soundSource]] call RPG_fnc_dialogueBroadcast;
    [_speaker, 0] remoteExecCall ["RPG_fnc_animateTalking", 0];
};
