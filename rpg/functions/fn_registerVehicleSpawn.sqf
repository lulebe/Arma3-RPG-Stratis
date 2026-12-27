// Server: turns an Eden Game Logic into a vehicle spawn point. One of the classes is picked at
// random for every new vehicle; land vehicles, aircraft and boats all work.
// [this, ["C_Offroad_01_F", "C_Quadbike_01_F"]] call RPG_fnc_registerVehicleSpawn
// Eden init fields run before initServer.sqf has loaded the config, so this only records the
// spawn point. RPG_fnc_initVehicleSpawns creates the vehicles.
params [["_logic", objNull], ["_classes", []]];

if (!isServer || {isNull _logic}) exitWith {};
if (isNil "RPG_vehicleSpawns") then {RPG_vehicleSpawns = []};

private _validClasses = _classes select {isClass (configFile >> "CfgVehicles" >> _x)};
if (count _validClasses < count _classes || {_classes isEqualTo []}) then {
    diag_log format [
        "[RPG] Vehicle spawn at %1 has missing or unknown classes: %2",
        getPosATL _logic,
        _classes - _validClasses
    ];
};
if (_validClasses isEqualTo []) exitWith {};

RPG_vehicleSpawns pushBack [getPosASL _logic, getDir _logic, _validClasses];
