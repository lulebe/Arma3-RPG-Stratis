// Server: spawns a vehicle the player has unlocked on the Eden marker "<homeId>_vehiclespawn".
params [["_terminal", objNull], ["_className", ""], ["_player", objNull]];

if (!isServer || {isNull _terminal} || {isNull _player}) exitWith {};
private _homeId = _terminal getVariable ["RPG_homeTerminalId", ""];
if !(RPG_ownedHomes getOrDefault [_homeId, false]) exitWith {};
private _characterId = [_player] call RPG_fnc_getCharacterId;
if !(_className in (RPG_merchantUnlocks getOrDefault [_characterId, []])) exitWith {
    ["You have not unlocked this vehicle."] remoteExecCall ["RPG_fnc_homeTerminalResult", _player];
};

private _marker = format ["%1_vehiclespawn", _homeId];
private _position = getMarkerPos _marker;
if (_position isEqualTo [0, 0, 0]) exitWith {
    [format ["This home has no marker named %1.", _marker]] remoteExecCall ["RPG_fnc_homeTerminalResult", _player];
};
_position set [2, 0];

// Wrecks and empty vehicles from this terminal make room; anything else blocks the spot.
private _nearby = nearestObjects [_position, ["LandVehicle", "Air", "Ship", "CAManBase"], RPG_homeVehicleClearRadius];
private _replaceable = _nearby select {
    !(_x isKindOf "CAManBase") && {
        !alive _x || {
            _x getVariable ["RPG_isHomeVehicle", false] && {
                if (unitIsUAV _x) then {!isUAVConnected _x} else {(crew _x) findIf {alive _x} < 0}
            }
        }
    }
};
private _isBlocked = (_nearby - _replaceable) findIf {alive _x} >= 0;
if (_isBlocked) exitWith {
    ["The vehicle spot is blocked. Clear it first."] remoteExecCall ["RPG_fnc_homeTerminalResult", _player];
};
{
    private _oldVehicle = _x;
    {_oldVehicle deleteVehicleCrew _x} forEach (crew _oldVehicle);
    // Deletion finishes after this frame, so move it out of the way of the new vehicle.
    _oldVehicle setPosATL [0, 0, 1000];
    deleteVehicle _oldVehicle;
} forEach _replaceable;

private _vehicle = createVehicle [_className, _position, [], 0, "CAN_COLLIDE"];
_vehicle setDir (markerDir _marker);
_vehicle setPosATL _position;
_vehicle setVectorUp (surfaceNormal _position);
_vehicle setVariable ["RPG_isHomeVehicle", true];
// Default cargo would hand out free weapons and ammunition.
clearWeaponCargoGlobal _vehicle;
clearMagazineCargoGlobal _vehicle;
clearItemCargoGlobal _vehicle;
clearBackpackCargoGlobal _vehicle;
if (unitIsUAV _vehicle) then {createVehicleCrew _vehicle};

[
    format ["%1 is ready.", getText (configFile >> "CfgVehicles" >> _className >> "displayName")],
    "",
    true
] remoteExecCall ["RPG_fnc_homeTerminalResult", _player];
