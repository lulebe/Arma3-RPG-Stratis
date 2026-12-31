// Returns the magazine class to give a unit for one of its weapons: the loaded one, or else the first that
// fits. Only looks at the main muzzle, not at an underbarrel grenade launcher. Returns "" without a weapon.
params [["_unit", objNull], ["_weapon", ""]];

if (_weapon isEqualTo "") exitWith {""};

private _loaded = switch (_weapon) do {
    case (primaryWeapon _unit): {primaryWeaponMagazine _unit};
    case (secondaryWeapon _unit): {secondaryWeaponMagazine _unit};
    case (handgunWeapon _unit): {handgunMagazine _unit};
    default {[]};
};
private _fitting = compatibleMagazines [_weapon, "this"];
private _fittingLower = _fitting apply {toLower _x};
_loaded = _loaded select {toLower _x in _fittingLower};
_fitting = _fitting select {getNumber (configFile >> "CfgMagazines" >> _x >> "scope") isEqualTo 2};
(_loaded + _fitting) param [0, ""]
