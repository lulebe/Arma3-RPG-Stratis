// Client: puts one unlocked gear item on the player, replacing what is in its slot.
// Returns a message for the player.
params [["_className", ""]];

private _catalogIndex = RPG_merchantCatalog findIf {(_x select 0) isEqualTo _className};
if (_catalogIndex < 0 || {!(RPG_clientMerchantUnlocks getOrDefault [_className, false])}) exitWith {
    "You have not unlocked this item."
};
(RPG_merchantCatalog select _catalogIndex) params ["", "_categoryId", "", "_kind"];

private _config = switch (_kind) do {
    case "vehicle": {configFile >> "CfgVehicles" >> _className};
    case "glasses": {configFile >> "CfgGlasses" >> _className};
    default {configFile >> "CfgWeapons" >> _className};
};
private _message = format ["Equipped %1.", getText (_config >> "displayName")];
private _loadout = getUnitLoadout player;

// Clothing: the contents move into the new container.
if (_categoryId in ["gear_uniform", "gear_vest", "gear_backpack"]) exitWith {
    private _slot = 3 + (["gear_uniform", "gear_vest", "gear_backpack"] find _categoryId);
    private _contents = (_loadout select _slot) param [1, []];
    private _container = objNull;
    switch (_categoryId) do {
        case "gear_uniform": {
            removeUniform player;
            player forceAddUniform _className;
            _container = uniformContainer player;
        };
        case "gear_vest": {
            removeVest player;
            player addVest _className;
            _container = vestContainer player;
        };
        case "gear_backpack": {
            removeBackpack player;
            player addBackpack _className;
            clearAllItemsFromBackpack player;
            _container = backpackContainer player;
        };
    };
    if ([_contents, _container] call RPG_fnc_stowInventory) then {
        _message
    } else {
        _message + " Items that did not fit are on the ground."
    }
};

// Attachments go on the weapon in the player's hands. An attachment they replace is kept,
// unless the player has unlocked it and can take it again for free.
if (_categoryId isEqualTo "gear_attachments") exitWith {
    private _weapon = currentWeapon player;
    private _weaponSlot = [primaryWeapon player, secondaryWeapon player, handgunWeapon player] find _weapon;
    if (_weapon isEqualTo "" || {_weaponSlot < 0}) exitWith {"Take a weapon in your hands first."};
    if !(toLower _className in ((compatibleItems _weapon) apply {toLower _x})) exitWith {
        "This does not fit the weapon in your hands."
    };

    // ItemInfo types in the order of weaponAccessories: muzzle, side rail, optic, bipod.
    private _index = [101, 301, 201, 302] find getNumber (_config >> "ItemInfo" >> "type");
    private _old = (player weaponAccessories _weapon) select _index;
    switch (_weaponSlot) do {
        case 0: {
            if (_old isNotEqualTo "") then {player removePrimaryWeaponItem _old};
            player addPrimaryWeaponItem _className;
        };
        case 1: {
            if (_old isNotEqualTo "") then {player removeSecondaryWeaponItem _old};
            player addSecondaryWeaponItem _className;
        };
        case 2: {
            if (_old isNotEqualTo "") then {player removeHandgunItem _old};
            player addHandgunItem _className;
        };
    };

    _message = format ["Attached %1.", getText (_config >> "displayName")];
    if (_old isEqualTo "" || {(keys RPG_clientMerchantUnlocks) findIf {toLower _x isEqualTo toLower _old} >= 0}) exitWith {
        _message
    };
    private _oldName = getText (configFile >> "CfgWeapons" >> _old >> "displayName");
    if ([[[_old, 1]]] call RPG_fnc_stowInventory) then {
        format ["%1 %2 is in your inventory.", _message, _oldName]
    } else {
        format ["%1 %2 is on the ground.", _message, _oldName]
    }
};

if (_categoryId isEqualTo "gear_headgear") exitWith {
    player addHeadgear _className;
    _message
};
if (_kind isEqualTo "glasses") exitWith {
    player addGoggles _className;
    _message
};

// Items with their own slot. linkItem replaces the old one. ItemInfo type 621 is a UAV Terminal,
// which goes in the GPS slot.
if (toLower getText (_config >> "simulation") in [
    "nvgoggles", "itemmap", "itemgps", "itemcompass", "itemwatch", "itemradio"
] || {getNumber (_config >> "ItemInfo" >> "type") isEqualTo 621}) exitWith {
    player linkItem _className;
    _message
};

// Weapons and binoculars, by CfgWeapons type: loadout index of the slot.
private _slot = switch (getNumber (_config >> "type")) do {
    case 1: {0};
    case 4: {1};
    case 2: {2};
    case 4096: {8};
    default {-1};
};
if (_slot < 0) exitWith {
    if (player canAdd _className) then {
        player addItem _className;
        format ["Added %1.", getText (_config >> "displayName")]
    } else {
        "No room in your inventory."
    }
};

private _oldWeapon = _loadout select _slot;
private _oldClass = _oldWeapon param [0, ""];
private _wasInHands = currentWeapon player in ["", _oldClass];
if (_oldClass isNotEqualTo "") then {player removeWeapon _oldClass};
player addWeapon _className;
[] call RPG_fnc_removeUnfitAmmo;

// Magazines that were loaded in the old weapon stay if they fit the new one.
private _newWeapon = (getUnitLoadout player) select _slot;
private _compatible = (compatibleMagazines _className) apply {toLower _x};
{
    private _loaded = _oldWeapon param [_x, []];
    if (_loaded isNotEqualTo [] && {toLower (_loaded select 0) in _compatible}) then {
        _loaded params ["_magazine", "_ammo"];
        if ((_newWeapon param [_x, []]) isEqualTo []) then {
            player addWeaponItem [_className, [_magazine, _ammo], true];
        } else {
            [[[_magazine, 1, _ammo]]] call RPG_fnc_stowInventory;
        };
    };
} forEach [4, 5];

if (_wasInHands && {_slot isNotEqualTo 8}) then {player selectWeapon _className};
_message
