// Server: turns Arma's dynamic simulation on for every AI group, wherever it came from. The engine
// then freezes groups that are far from all players. Called by the loop in RPG_fnc_initQuestSystem,
// so it also covers groups that scripts create later. Agents have no group and are not affected.
if (!isServer) exitWith {};

{
    private _units = units _x;
    // The engine does not allow it for groups with a player.
    if (_units isEqualTo [] || {(_units findIf {isPlayer _x}) >= 0}) then {continue};

    private _staysAwake = _x getVariable ["RPG_noDynamicSimulation", false] || {
        (_units findIf {
            private _vehicle = objectParent _x;
            _x getVariable ["RPG_noDynamicSimulation", false] ||
            // Aircraft would stop in mid-air, and players fly drones far away from themselves.
            {_vehicle isKindOf "Air"} ||
            {unitIsUAV _vehicle} ||
            // L_ambiDrive traffic spawns beyond the freeze distance and deletes cars that do not move.
            {(_x getVariable ["L_ambiDrive_civManagerArray", []]) isNotEqualTo []}
        }) >= 0
    };
    if ((dynamicSimulationEnabled _x) isEqualTo _staysAwake) then {
        _x enableDynamicSimulation !_staysAwake;
    };
} forEach allGroups;
