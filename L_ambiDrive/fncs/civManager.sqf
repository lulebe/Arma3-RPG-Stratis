/*
*	Author: LAxemann
*
*	Desc: 
*   Manages the spawning of civilians and cars
*
*	Params:
*	None
*
*	Returns:
*	Nothing
*
*	Example: 
*   call L_ambiDrive_fnc_civManager
* =================================================*/
params ["_civ"];
private _varArray = _civ getVariable ["L_ambiDrive_civManagerArray",[]];
if (isNull _civ || {_varArray isEqualTo []}) exitWith {};
_varArray params ["_lastCheck", "_spawnTime", "_spawnPos", "_lastPosCar", "_lastUnstuckTry", "_car", "_status", "_goalPos"];

if (isNull _car) exitWith {
	private _index = L_ambiDrive_civs find _civ;
	if (_index >= 0) then {L_ambiDrive_civs deleteAt _index};
	deleteVehicle _civ;
};

private _delay = 2.5;
private _timeSinceSpawn = time - _spawnTime;
private _removed = false;

// Check if object(s) should be deleted
if ((time - _lastCheck) >= 5) then {
	if (alive _civ) then {
		// If criteria met, delete, otherwise set time for next check
		if ( ([_civ] call L_ambiDrive_fnc_deleteCheck) OR ((_timeSinceSpawn >= 5) && ((_civ distance _spawnPos) < 5)) ) then {
			private _deleteArray = [[_civ], [_civ, _car]] select ((_civ distance _car) <= 200);
			private _grp = group _civ;
			private _index = L_ambiDrive_civs find _civ;
			if (_index >= 0) then {L_ambiDrive_civs deleteAt _index};
			_deleteArray apply {
				deleteVehicle _x;
			};
			deleteGroup _grp;
			_removed = true;
		};
	} else {
		if ([_car] call L_ambiDrive_fnc_deleteCheck) then {
			deleteVehicle _car;
		};		
	};
	_lastCheck = time;
};


if (!_removed) then {
	if (alive _car) then {
		private _checkAt = _civ getVariable ["L_ambiDrive_lastProgressCheckAt", time];
		if ((time - _checkAt) >= L_ambiDrive_stuckCheckSeconds) then {
			private _lastPos = _civ getVariable ["L_ambiDrive_lastProgressPos", getPosATL _car];
			if ((getPosATL _car) distance _lastPos < L_ambiDrive_stuckDistance) then {
				private _index = L_ambiDrive_civs find _civ;
				if (_index >= 0) then {L_ambiDrive_civs deleteAt _index};
				deleteVehicleCrew _car;
				deleteVehicle _car;
				_removed = true;
			};
			if (!_removed) then {
				_civ setVariable ["L_ambiDrive_lastProgressCheckAt", time];
				_civ setVariable ["L_ambiDrive_lastProgressPos", getPosATL _car];
			};
		};
	};

	// Driver dead or gone, or car destroyed. A driver can survive inside the wreck.
	if (!_removed && {!alive _car || {!alive _civ} || {vehicle _civ isNotEqualTo _car}}) then {
		private _cleanupAt = _civ getVariable ["L_ambiDrive_exitCleanupAt", 0];
		if (_cleanupAt isEqualTo 0) then {
			_cleanupAt = time + L_ambiDrive_exitCleanupSeconds;
			_civ setVariable ["L_ambiDrive_exitCleanupAt", _cleanupAt];
		};
		if (time >= _cleanupAt) then {
			private _index = L_ambiDrive_civs find _civ;
			if (_index >= 0) then {L_ambiDrive_civs deleteAt _index};
			if (!isNull _civ) then {
				deleteVehicle _civ;
			};
			if (!isNull _car) then {
				deleteVehicle _car;
			};
			_removed = true;
		};
	};

	if (!_removed) then {
	/* Check if the civilian is alive and if so, check if it needs a waypoint (0) or is moving (1) */
	if (alive _civ) then {
		// Status 0 = Searching, Status 1 = moving to goal
		if ((_status == 0) || ((_civ distance _goalPos) < 150)) then {
			private _searchPos = [getPosATL _civ, 700 + (random 500)] call L_ambiDrive_fnc_getRandomPos;
			private _road = [_searchPos] call L_ambiDrive_fnc_findRoad;
			if (!isNull _road && {(L_ambiDrive_blackList findIf {_road inArea _x}) < 0}) then {
				_goalPos = getPosATL _road;
				_civ doMove _goalPos;
				_status = 1;
			};
		} else {
			_civ doMove _goalPos;
			_delay = 4;
		};
	} else {
		_delay = 15;
	};
	
	/* Check if both, the car and civ, are alive */
	if (alive _civ && {alive _car}) then {
		/* Speed limit in cities */
		private _speedLimit = L_ambiDrive_speedLimit;
		// This only runs every few seconds, so also look at where the car will be soon
		private _aheadPos = _car getPos [((speed _car) max 0) / 3.6 * L_ambiDrive_cityLookAheadSeconds, getDir _car];
		if (([getPos _car, _aheadPos] findIf {(_x getEnvSoundController "houses") >= 0.7}) >= 0) then {
			_speedLimit = L_ambiDrive_speedLimitCity;
		};
		_car limitSpeed _speedLimit;
		_civ limitSpeed _speedLimit;
		
		/* Check if car got stuck and set status back to "assign new WP" */
		if (((_civ distance _lastPosCar) <= 2.5) && {_timeSinceSpawn >= 10} && {(time - _lastUnstuckTry) >= 10} && {_civ in _car}) then {
			_status = 0;
			// player setpos (_lastPosCar); // Debugging
			_delay = 1;
			_lastUnstuckTry = time;
		};
	};
	
	if (alive _car) then {
		_lastPosCar = getPos _car;
	};
	
	_civ setVariable ["L_ambiDrive_civManagerArray",[_lastCheck,_spawnTime,_spawnPos,_lastPosCar,_lastUnstuckTry,_car,_status,_goalPos]];
	[L_ambiDrive_fnc_civManager, [_civ], _delay] call CBA_fnc_waitAndExecute;
	};
};





