// Client: makes the keys of the skills work. Runs at the start and after loading a savegame.
// RPG_fnc_prepareSkillCall ignores a second handler for the same key press.
if (!hasInterface) exitWith {};

addUserActionEventHandler [RPG_airStrikeKey, "Activate", {call RPG_fnc_callAirStrike}];
addUserActionEventHandler [RPG_supplyDropKey, "Activate", {call RPG_fnc_callSupplyDrop}];
