// Server: makes a civilian persistent for a runtime civilian quest.
// This is opt-in and has no callers until generated civilian quests exist.
// It stops normal ambient despawning and wandering until endCivilianPersistence.
params [["_civilian", objNull, [objNull]]];

if (!isServer || {isNull _civilian} || {!alive _civilian}) exitWith { false };
if (!(_civilian getVariable ["RPG_ambientCivilian", false])) exitWith { false };
if (_civilian getVariable ["RPG_civilianPersistent", false]) exitWith { true };

_civilian setVariable ["RPG_civilianWander", false];
_civilian setVariable ["RPG_civilianMoving", false];
_civilian setVariable ["RPG_civilianPersistent", true, true];
doStop _civilian;
true
