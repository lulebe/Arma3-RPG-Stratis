// Client: removes carried ammunition that no equipped weapon can use.
// Grenades, explosives and magazines without ammunition (documents, money) stay.
private _compatible = [];
{
    if (_x isNotEqualTo "") then {
        _compatible append ((compatibleMagazines _x) apply {toLower _x});
    };
} forEach [
    primaryWeapon player, secondaryWeapon player, handgunWeapon player, binocular player, "Throw", "Put"
];

private _carried = magazines player;
{
    if (
        !(toLower _x in _compatible) &&
        {getText (configFile >> "CfgMagazines" >> _x >> "ammo") isNotEqualTo ""}
    ) then {
        player removeMagazines _x;
    };
} forEach (_carried arrayIntersect _carried);
