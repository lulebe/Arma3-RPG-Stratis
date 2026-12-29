/*
*	Author: LAxemann
*
*	Desc: 
*   Spawns a car
*
*	Params:
*	0 - Position where to spawn
*	1 - Direction the car faces
*
*	Returns:
*	Object - Car, empty vehicle
*
*	Example: 
*   [_spawnPos, _spawnDir] call L_ambiDrive_fnc_spawnCar
* =================================================*/
params ["_spawnPos", "_spawnDir"];

private _type 		= L_ambiDrive_carClasses call BIS_fnc_selectRandom;
// Turn the car before it is placed: setVehiclePosition uses the direction when it looks for a free
// spot, and AI drivers can stop seeing obstacles when setDir comes last.
private _car 		= createVehicle [_type, [0,0,0], [], 0, "CAN_COLLIDE"];
_car setDir _spawnDir;
_car setVehiclePosition [_spawnPos, [], 0, "NONE"];
_car allowCrewInImmobile true;
_car lock 2;
clearItemCargoGlobal _car;
clearMagazineCargoGlobal _car;
clearWeaponCargoGlobal _car;
clearBackpackCargoGlobal _car;

// Crashes, rollovers and fire have no ammo class. Keep the old damage for them, so that only
// bullets and explosions can damage or destroy traffic.
_car addEventHandler ["HandleDamage", {
	params ["_vehicle", "", "_damage", "", "_ammo", "_hitIndex"];
	if (_ammo isNotEqualTo "") exitWith {_damage};
	if (_hitIndex < 0) then {damage _vehicle} else {_vehicle getHitIndex _hitIndex}
}];

_car;