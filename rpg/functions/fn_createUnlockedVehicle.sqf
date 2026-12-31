// Server: creates a vehicle a player has unlocked, with empty cargo. Returns the vehicle.
params [["_className", ""], ["_position", [0, 0, 0]]];

private _vehicle = createVehicle [_className, _position, [], 0, "CAN_COLLIDE"];
_vehicle setVariable ["RPG_isHomeVehicle", true];
// Default cargo would hand out free weapons and ammunition.
clearWeaponCargoGlobal _vehicle;
clearMagazineCargoGlobal _vehicle;
clearItemCargoGlobal _vehicle;
clearBackpackCargoGlobal _vehicle;
if (unitIsUAV _vehicle) then {createVehicleCrew _vehicle};
_vehicle
