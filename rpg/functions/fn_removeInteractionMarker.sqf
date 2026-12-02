params [["_target", objNull, [objNull]]];

if (!isServer || {isNull _target}) exitWith {};

private _sphere = _target getVariable ["RPG_interactionMarker", objNull];
if (!isNull _sphere) then {
    detach _sphere;
    deleteVehicle _sphere;
};
_target setVariable ["RPG_interactionMarker", nil];
