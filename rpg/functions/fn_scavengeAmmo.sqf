// Client: gives the player ammunition for one of their weapons, found on a dead enemy. If some of its
// magazines are not full, it fills all of them. Otherwise it adds new ones, up to a limit.
// Returns what the player got as text for the notice, or "" if they needed nothing.
//   _limit : no new magazines once the player has this many for the weapon, with the loaded one.
params [["_weapon", ""], ["_limit", 0]];

if (_weapon isEqualTo "") exitWith {""};

// "this" is the main muzzle, so grenades for an underbarrel launcher do not count.
private _fitting = (compatibleMagazines [_weapon, "this"]) apply {toLower _x};
private _count = 0;
private _isRefilled = false;

{
    _x params ["_magazine", "_ammo", "_isLoaded", "", "_muzzle"];
    if (_isLoaded && {toLower _muzzle isEqualTo toLower _weapon}) then {
        _count = _count + 1;
        private _capacity = getNumber (configFile >> "CfgMagazines" >> _magazine >> "count");
        if (_ammo < _capacity) then {
            player setAmmo [_weapon, _capacity];
            _isRefilled = true;
        };
    };
} forEach (magazinesAmmoFull [player, true]);

{
    private _container = _x;
    private _magazines = magazinesAmmoCargo _container;
    private _isChanged = false;
    {
        _x params ["_magazine", "_ammo"];
        if (toLower _magazine in _fitting) then {
            _count = _count + 1;
            private _capacity = getNumber (configFile >> "CfgMagazines" >> _magazine >> "count");
            if (_ammo < _capacity) then {
                _x set [1, _capacity];
                _isChanged = true;
            };
        };
    } forEach _magazines;
    // The rounds of a single stored magazine cannot be changed, so put all of them in again.
    if (_isChanged) then {
        clearMagazineCargoGlobal _container;
        {
            _x params ["_magazine", "_ammo"];
            _container addMagazineAmmoCargo [_magazine, 1, _ammo];
        } forEach _magazines;
        _isRefilled = true;
    };
} forEach ([uniformContainer player, vestContainer player, backpackContainer player] select {!isNull _x});

if (_isRefilled) exitWith {
    format ["rounds to fill up your %1 magazines", getText (configFile >> "CfgWeapons" >> _weapon >> "displayName")]
};

private _newCount = RPG_scavengerMagazines min (_limit - _count);
private _magazine = [player, _weapon] call RPG_fnc_getWeaponMagazine;
if (_newCount < 1 || {_magazine isEqualTo ""} || {!(player canAdd [_magazine, _newCount])}) exitWith {""};
[[[_magazine, _newCount]]] call RPG_fnc_stowInventory;
format ["%1 x %2", _newCount, getText (configFile >> "CfgMagazines" >> _magazine >> "displayName")]
