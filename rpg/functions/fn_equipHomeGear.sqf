// Client: puts one unlocked gear item on the player, replacing what is in its slot.
// Returns a message for the player.
params [["_className", ""]];

private _catalogIndex = RPG_merchantCatalog findIf {(_x select 0) isEqualTo _className};
if (_catalogIndex < 0 || {!(RPG_clientMerchantUnlocks getOrDefault [_className, false])}) exitWith {
    "This item is not unlocked."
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

if (_categoryId isEqualTo "gear_headgear") exitWith {
    player addHeadgear _className;
    _message
};
if (_kind isEqualTo "glasses") exitWith {
    player addGoggles _className;
    _message
};

// Items with their own slot. linkItem replaces the old one.
if (toLower getText (_config >> "simulation") in [
    "nvgoggles", "itemmap", "itemgps", "itemcompass", "itemwatch", "itemradio"
]) exitWith {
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
