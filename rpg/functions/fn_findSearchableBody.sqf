// Client: returns the nearest dead enemy a player on foot can search, or objNull.
params [["_unit", objNull]];

if (!isNull objectParent _unit || {_unit getVariable ["RPG_isDowned", false]}) exitWith {objNull};

private _nearest = objNull;
private _nearestDistance = RPG_scavengerDistance;
{
    private _distance = _unit distance _x;
    if (
        _distance <= _nearestDistance &&
        {_x getVariable ["RPG_isSearchable", false]} &&
        {isNull objectParent _x}
    ) then {
        _nearest = _x;
        _nearestDistance = _distance;
    };
} forEach allDeadMen;
_nearest
