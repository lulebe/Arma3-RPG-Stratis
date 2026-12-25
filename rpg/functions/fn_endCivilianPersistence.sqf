// Server: stops an accepted civilian quest from keeping its giver persistent.
params [["_civilian", objNull]];

if (!isServer || {isNull _civilian}) exitWith {false};
if (!(_civilian getVariable ["RPG_civilianPersistent", false])) exitWith {true};

_civilian setVariable ["RPG_civilianPersistent", false, true];
_civilian setVariable ["RPG_civilianWander", true];
_civilian setVariable ["RPG_civilianNextMove", time + 5];
true
