// Server: installs one mission-wide kill handler, for civilian reputation and for searchable bodies.
// It does not add per-unit event handlers or polling loops.
if (!isServer) exitWith {};
if (!isNil "RPG_civilianReputationInitialized") exitWith {};

RPG_civilianReputationInitialized = true;

addMissionEventHandler ["EntityKilled", {
    params ["_killed", "_killer", "_instigator"];
    [_killed, _killer, _instigator] call RPG_fnc_handleCivilianKilled;
    [_killed] call RPG_fnc_markSearchableBody;
}];
