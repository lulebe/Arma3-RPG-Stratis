// Server: replaces the content of a supply crate with First Aid Kits and ammunition for a player's weapons.
// From rank 2 on, it also has rockets, grenades and explosives. Amounts are in skillEffects.sqf.
params [["_crate", objNull], ["_player", objNull], ["_rank", 1]];

clearWeaponCargoGlobal _crate;
clearMagazineCargoGlobal _crate;
clearItemCargoGlobal _crate;
clearBackpackCargoGlobal _crate;

_crate addItemCargoGlobal ["FirstAidKit", RPG_supplyDropFirstAidKits];
private _supplies = [
    [[_player, primaryWeapon _player] call RPG_fnc_getWeaponMagazine, RPG_supplyDropMagazines],
    [[_player, handgunWeapon _player] call RPG_fnc_getWeaponMagazine, RPG_supplyDropMagazines]
];
if (_rank >= 2) then {
    _supplies pushBack [[_player, secondaryWeapon _player] call RPG_fnc_getWeaponMagazine, RPG_supplyDropRockets];
    _supplies append RPG_supplyDropExplosives;
};
{
    _x params ["_magazine", "_count"];
    if (_magazine isNotEqualTo "") then {_crate addMagazineCargoGlobal [_magazine, _count]};
} forEach _supplies;
