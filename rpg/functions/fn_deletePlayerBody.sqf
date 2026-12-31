// Server, internal, scheduled: removes the body a player left behind and the weapons it dropped.
// The player keeps their gear in their character record, so it must not exist twice.
params [["_body", objNull]];

sleep 1; // after a respawn, onPlayerRespawn.sqf still reads the body
if (isNull _body) exitWith {};

{deleteVehicle _x} forEach (getCorpseWeaponholders _body);
private _vehicle = objectParent _body;
if (isNull _vehicle) then {
    deleteVehicle _body;
} else {
    [_vehicle, _body] remoteExecCall ["deleteVehicleCrew", _vehicle];
};
