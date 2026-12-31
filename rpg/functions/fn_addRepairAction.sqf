// Client: gives the player's body the hold action that repairs vehicles, without a toolkit. It only shows
// with rank 3 in Driving or Pilot and next to a damaged vehicle. Runs at the start and after every respawn.
params [["_unit", objNull]];

if (!hasInterface || {isNull _unit}) exitWith {};

private _icon = "\a3\ui_f\data\IGUI\Cfg\Actions\repair_ca.paa";
[
    _unit,
    "<t color='#C5D79B'>Repair vehicle</t>",
    _icon,
    _icon,
    "_this isEqualTo _target && {!isNull ([_this] call RPG_fnc_findRepairVehicle)}",
    "!isNull ([_caller] call RPG_fnc_findRepairVehicle)",
    {},
    {},
    {
        params ["", "_caller"];
        ([_caller] call RPG_fnc_findRepairVehicle) setDamage 0;
    },
    {},
    [],
    RPG_repairSeconds,
    1000,
    false,
    false
] call BIS_fnc_holdActionAdd;
