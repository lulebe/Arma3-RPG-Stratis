// Server: ends the hunt of a group. It gets its old settings back and returns to its waypoints, or
// to the place where the hunt started.
params [["_group", grpNull]];

(_group getVariable ["RPG_huntGroupBefore", ["YELLOW", "NORMAL", true]]) params ["_combatMode", "_speedMode", "_attackEnabled"];
_group setVariable ["RPG_isHunting", false];
_group setVariable ["RPG_huntHomeUntil", time + RPG_huntReturnSeconds];
_group setCombatMode _combatMode;
_group setSpeedMode _speedMode;
_group enableAttack _attackEnabled;

private _leader = leader _group;
{
    private _unit = _x;
    private _before = _unit getVariable ["RPG_huntUnitBefore", []];
    if (_before isNotEqualTo []) then {
        _before params ["_stance", "_features"];
        _unit setUnitPos _stance;
        {_unit enableAI _x} forEach _features;
        _unit setVariable ["RPG_huntUnitBefore", nil];
        _unit setVariable ["RPG_huntOrder", nil];
        _unit doFollow _leader;
    };
} forEach units _group;

// Every group has a waypoint 0 at its start, which is no order.
private _waypoint = currentWaypoint _group;
if (count waypoints _group > 1 && {_waypoint < count waypoints _group}) then {
    _group setCurrentWaypoint [_group, _waypoint];
} else {
    _leader doMove (_group getVariable ["RPG_huntHome", getPosATL _leader]);
};
