// Server: installs one mission-wide civilian-kill handler.
// It does not add per-unit event handlers or polling loops.
if (!isServer) exitWith {};
if (!isNil "RPG_civilianReputationInitialized") exitWith {};

RPG_civilianReputationInitialized = true;

addMissionEventHandler ["EntityKilled", {
    params ["_killed", "_killer", "_instigator"];
    [_killed, _killer, _instigator] call RPG_fnc_handleCivilianKilled;
}];
