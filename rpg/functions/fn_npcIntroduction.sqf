// Server: sets what an NPC says about themselves in their first conversation with any player. After that the usual
// options follow in the same conversation. Goes in the NPC's init field, before or after the registration calls.
//   [this, ["I'm always here on the court.", "I could show you some stuff."]] call RPG_fnc_npcIntroduction;
// _lines : one text, or a list of texts and [text, sound, duration], where sound is a path in the mission folder.
params [["_npc", objNull], ["_lines", []]];

if (!isServer) exitWith {};

if (_lines isEqualType "") then {_lines = [_lines]};
_npc setVariable ["RPG_npcIntroduction", _lines apply {if (_x isEqualType "") then {[_x]} else {_x}}];
[_npc] call RPG_fnc_colorInteractionMarker;
