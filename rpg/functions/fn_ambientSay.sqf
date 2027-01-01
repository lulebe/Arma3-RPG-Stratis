// Server: a character says one line in passing. Players near them read it in the normal chat log
// and hear the voice file from where the speaker stands. No window, no subtitle, nobody is held.
//   [_npc, "Spare a coin?"] call RPG_fnc_ambientSay
//   _speaker  : an NPC, agent or any other object (e.g. a radio).
//   _text     : the line.
//   _sound    : optional, mission path of a voice file or RPG_fnc_questAudio ("" for none).
//   _duration : seconds the line takes; -1 derives it from the text length. Set it to the voice
//               file's length when a sound is given.
//   _distance : how close players must be; -1 uses RPG_ambientDialogueDistance.
// Players who come near while the line is running join in at that point: they get the text and the
// rest of the voice.
// Scheduled code waits for the duration, so several calls in a row make a conversation; called
// unscheduled it only plays the line. Returns the duration.
params [["_speaker", objNull], ["_text", ""], ["_sound", ""], ["_duration", -1], ["_distance", -1]];

if (!isServer || {!alive _speaker} || {_text isEqualTo ""}) exitWith {0};

if (_duration < 0) then {
    _duration = RPG_dialogueMinSeconds max (count _text * RPG_dialogueSecondsPerCharacter);
};
if (_distance < 0) then {_distance = RPG_ambientDialogueDistance};

[_speaker, _duration] remoteExecCall ["RPG_fnc_animateTalking", 0];

private _deliver = {
    params ["_speaker", "_text", "_sound", "_duration", "_distance"];
    private _name = [_speaker] call RPG_fnc_getDialogueName;
    private _startTime = time;
    // Remembers machines instead of units, so that nobody gets the line again after a respawn.
    private _reached = [];
    while {time < _startTime + _duration} do {
        if (alive _speaker) then {
            private _listeners = allPlayers select {
                (_x distance _speaker) <= _distance && {!(owner _x in _reached)}
            };
            if (_listeners isNotEqualTo []) then {
                _reached append (_listeners apply {owner _x});
                ["ambient", [_speaker, _name, _text, _sound, _distance, time - _startTime]]
                    remoteExecCall ["RPG_fnc_dialogueClientEvent", _listeners];
            };
        };
        sleep (0.5 min (_startTime + _duration - time));
    };
};
private _arguments = [_speaker, _text, _sound, _duration, _distance];
if (canSuspend) then {
    _arguments call _deliver;
} else {
    _arguments spawn _deliver;
};
_duration
