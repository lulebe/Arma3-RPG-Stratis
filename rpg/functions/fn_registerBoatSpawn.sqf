// Server: turns an Eden Game Logic into a boat spawn point.
// [this] call RPG_fnc_registerBoatSpawn
// [this, ["C_Rubberboat"]] call RPG_fnc_registerBoatSpawn
// Eden init fields run before initServer.sqf has loaded the config, so this only records the
// spawn point. RPG_fnc_initBoatSpawns creates the boats.
params [["_logic", objNull], ["_classes", []]];

if (!isServer || {isNull _logic}) exitWith {};
if (isNil "RPG_boatSpawns") then {RPG_boatSpawns = []};

private _position = getPosASL _logic;
_position set [2, 0]; // Boats are created relative to the water surface.
RPG_boatSpawns pushBack [_position, getDir _logic, _classes];
