// Server: makes a character say random lines while players are near, e.g. a beggar in the street.
// See RPG_fnc_ambientSay for what players see and hear.
//   [this, ["Spare a coin?", "I had a boat once."]] call RPG_fnc_registerAmbientDialogue
//   _lines    : list of texts and [text, sound, duration]. An empty list stops the character.
//   _distance : how close players must be; -1 uses RPG_ambientDialogueDistance.
//   _pause    : [shortest, longest] silence between two lines in seconds; [] uses
//               RPG_ambientDialoguePause.
// Registering again replaces the lines. Not saved: register at every start.
// Eden init fields run before initServer.sqf has loaded the config, so this only records the
// speaker. RPG_fnc_initAmbientDialogue plays the lines.
params [["_speaker", objNull], ["_lines", []], ["_distance", -1], ["_pause", []]];

if (!isServer || {isNull _speaker}) exitWith {};
if (isNil "RPG_ambientSpeakers") then {RPG_ambientSpeakers = []};

if (_lines isEqualTo []) exitWith {
    RPG_ambientSpeakers = RPG_ambientSpeakers - [_speaker];
};
_speaker setVariable ["RPG_ambientDialogue", [_lines, _distance, _pause]];
RPG_ambientSpeakers pushBackUnique _speaker;
