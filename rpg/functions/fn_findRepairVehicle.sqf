// Client: returns the damaged vehicle a player on foot looks at and can repair, or objNull.
// Repairs need rank 3 in Driving or Pilot.
params [["_unit", objNull]];

if (
    (["driving"] call RPG_fnc_getSkillRank) < 3 &&
    {(["piloting"] call RPG_fnc_getSkillRank) < 3}
) exitWith {objNull};
if (!isNull objectParent _unit || {_unit getVariable ["RPG_isDowned", false]}) exitWith {objNull};

private _vehicle = cursorObject;
if (!alive _vehicle || {["LandVehicle", "Air", "Ship"] findIf {_vehicle isKindOf _x} < 0}) exitWith {objNull};
// The distance is measured to the centre, so large vehicles need more.
if (_unit distance _vehicle > RPG_repairDistance + (sizeOf typeOf _vehicle) / 2) exitWith {objNull};

private _partDamage = (getAllHitPointsDamage _vehicle) param [2, []];
if (damage _vehicle <= 0 && {_partDamage findIf {_x > 0} < 0}) exitWith {objNull};
_vehicle
