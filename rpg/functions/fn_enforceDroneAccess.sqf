// Client: disconnects the player from a drone their Drones rank does not permit.
params [["_unit", objNull]];

private _drone = getConnectedUAV _unit;
// getConnectedUAV can be null for a drone simulated by another machine; the camera still shows it.
if (isNull _drone && {unitIsUAV cameraOn}) then {_drone = cameraOn};
if (isNull _drone) exitWith {};

private _requiredRank = 2;
if (_drone isKindOf "Air") then {
    _requiredRank = 3;
    if (RPG_smallDroneClasses findIf {_drone isKindOf _x} >= 0) then {_requiredRank = 1};
};
if ((["drones"] call RPG_fnc_getSkillRank) >= _requiredRank) exitWith {};

_unit connectTerminalToUAV objNull;
[
    "TRAINING NEEDED",
    format ["That drone requires %1 rank %2.", RPG_skillNames get "drones", _requiredRank],
    "rpg\ui\images\lock_ca.paa",
    [0.92, 0.42, 0.34, 1]
] call RPG_fnc_showNotice;
