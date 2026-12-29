/*
*	Author: LAxemann
*
*	Desc: 
*   Spawns a civilian and returns it
*
*	Params:
*	0 - Position where to spawn
*
*	Returns:
*	Object - Civilian
*
*	Example: 
*   [_spawnPos] call L_ambiDrive_fnc_getRoadDir
* =================================================*/
params ["_spawnPos"];

private _type 	= selectRandom L_ambiDrive_civClasses;
private _grp 	= createGroup [civilian, true];
private _civ 	= _grp createUnit [_type, _spawnPos,[],0,""];

_civ allowDamage false;
_civ setBehaviour "safe";	// Stored in the group, so the driver must stay in this one
_civ setSkill 0;	// Set skill to 0, saves performance :)
_civ disableAI "RADIOPROTOCOL";
_civ disableAI "COVER";
_civ disableAI "AUTOTARGET";
_civ disableAI "FSM";
_civ allowFleeing 0;
_civ setCombatMode "BLUE";

_civ addEventHandler ["GetOutMan", {
	params ["_unit", "_role", "_vehicle", "_turret"];
	private _index = L_ambiDrive_civs find _unit;
	if (_index >= 0) then {L_ambiDrive_civs deleteAt _index};
	if (!isNull _unit) then {deleteVehicle _unit};
	[_vehicle] spawn {
		params ["_vehicle"];
		sleep L_ambiDrive_exitCleanupSeconds;
		if (!isNull _vehicle) then {deleteVehicle _vehicle};
	};
}];
L_ambiDrive_civs pushBack _civ;


_civ;