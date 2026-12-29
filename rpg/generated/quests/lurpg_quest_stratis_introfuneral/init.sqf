// The intro quest starts by itself on a new campaign. Once it was started, its saved status keeps
// this from running again.
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[_questId, "active"] call RPG_fnc_setQuestStatus;
