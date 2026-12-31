// Server: sets the text of a merchant's or teacher's map marker. Goes in the NPC's init field, before or
// after the registration calls. Without it, the marker shows the shop name or "Teacher".
//   [this, "Driving School"] call RPG_fnc_npcMarkerTitle;
params [["_npc", objNull], ["_title", ""]];

if (!isServer) exitWith {};

_npc setVariable ["RPG_npcMarkerTitle", _title];
[_npc] call RPG_fnc_updateNpcMarker;
