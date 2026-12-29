/*
*	Author: LAxemann
*
*	Desc: Caches the last 8 spawned positions
*
*	Params:
*	0 - Position
*
*	Example:
*	[_searchPos] call L_ambiDrive_fnc_posCache;
*/

params ["_pos"];

L_ambiDrive_posCache pushBack _pos;
if ((count L_ambiDrive_posCache) > 8) then {
	L_ambiDrive_posCache deleteAt 0;
};