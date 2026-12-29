/*
*	Author: LAxemann
*
*	Desc: 
*   gets the direction of one road tile to a connected one
*
*	Params:
*	0 - Road segment
*
*	Returns:
*	Direction to next road segment, or along the segment if it has no neighbour
*
*	Example: 
*   [_road] call L_ambiDrive_fnc_getRoadDir
* =================================================*/
params ["_road"];

private _connectedRoads = roadsConnectedTo _road;
if (_connectedRoads isEqualTo []) exitWith {
	private _info = getRoadInfo _road;
	(_info select 6) getDir (_info select 7)
};
_road getDir (_connectedRoads select 0)