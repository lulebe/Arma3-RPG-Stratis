// Server: makes a character give a speech once: all lines in order, starting when the first player
// gets close. See RPG_fnc_ambientSay for what players see and hear.
//   [_pastor, ["We are gathered here today.", "He was a good man."], 60, 25] call RPG_fnc_registerAmbientSpeech
//   _lines         : list of texts and [text, sound, duration]. An empty list cancels the speech.
//   _distance      : how close players must be to read and hear it; -1 uses RPG_ambientDialogueDistance.
//   _startDistance : how close the first player must come to start it; -1 uses _distance.
// Registering again replaces the speech and makes it ready to start once more. Not saved. Use
// RPG_fnc_waitForAmbientSpeech in steps.sqf to continue after it.
// Eden init fields run before initServer.sqf has loaded the config, so this only records the
// speech. RPG_fnc_initAmbientDialogue starts it.
params [["_speaker", objNull], ["_lines", []], ["_distance", -1], ["_startDistance", -1]];

if (!isServer || {isNull _speaker}) exitWith {};
if (isNil "RPG_ambientSpeeches") then {RPG_ambientSpeeches = []};

terminate (_speaker getVariable ["RPG_ambientSpeechThread", scriptNull]);
if (_lines isEqualTo []) exitWith {
    RPG_ambientSpeeches = RPG_ambientSpeeches - [_speaker];
    _speaker setVariable ["RPG_ambientSpeech", nil];
};
// Stays set until the speech is over.
_speaker setVariable ["RPG_ambientSpeech", [_lines, _distance, _startDistance]];
RPG_ambientSpeeches pushBackUnique _speaker;
