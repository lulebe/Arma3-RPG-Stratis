// Client: lists the player's equipped weapons and the attachments from the merchant catalog that fit them.
// Weapons that take none of these attachments are left out.
// Returns [[weapon class, weapon name, [attachment class in lower case, ...]], ...].
private _attachments = (RPG_merchantCatalog select {(_x select 1) isEqualTo "gear_attachments"}) apply {toLower (_x select 0)};
private _fits = [];
{
    if (_x isNotEqualTo "") then {
        private _fitting = ((compatibleItems _x) apply {toLower _x}) arrayIntersect _attachments;
        if (_fitting isNotEqualTo []) then {
            _fits pushBack [_x, getText (configFile >> "CfgWeapons" >> _x >> "displayName"), _fitting];
        };
    };
} forEach [primaryWeapon player, secondaryWeapon player, handgunWeapon player];
_fits
