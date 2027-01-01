// Client: lists what a home terminal offers the player right now.
// Returns [[categoryId, label, [[className, name, picture, status, details, enabled, untrained], ...], icon], ...].
// untrained is only set for ammunition: the player lacks a skill rank to use it. It can still be bought.
params [["_type", ""]];

private _groups = [];

if (_type isEqualTo "ammo") exitWith {
    private _money = [RPG_clientCharacterState, "money", 0] call RPG_fnc_characterRecordGet;
    private _carried = (magazines player) apply {toLower _x};
    private _sources = [];
    {
        private _weapon = _x;
        if (_weapon isNotEqualTo "") then {
            private _weaponMagazines = (compatibleMagazines _weapon) select {
                getNumber (configFile >> "CfgMagazines" >> _x >> "scope") isEqualTo 2
            };
            if (_weaponMagazines isNotEqualTo []) then {
                _sources pushBack [
                    _weapon,
                    getText (configFile >> "CfgWeapons" >> _weapon >> "displayName"),
                    _weaponMagazines,
                    "rpg\ui\images\item_magazine_ca.paa"
                ];
            };
        };
    } forEach [primaryWeapon player, secondaryWeapon player, handgunWeapon player, binocular player];
    _sources append RPG_ammoStock;
    // What the main weapon fires itself; its other magazines are for an underbarrel grenade launcher.
    private _mainMagazines = (compatibleMagazines [primaryWeapon player, "this"]) apply {toLower _x};

    {
        _x params ["_categoryId", "_label", "_magazines", "_icon"];
        private _items = [];
        {
            private _config = configFile >> "CfgMagazines" >> _x;
            if (isClass _config) then {
                private _className = configName _config;
                private _price = [_className] call RPG_fnc_getAmmoPrice;
                private _count = {_x isEqualTo toLower _className} count _carried;
                private _fits = player canAdd _className;
                private _details = format ["%1 CR each<br/>You carry %2", _price, _count];
                private _ammoConfig = configFile >> "CfgAmmo" >> getText (_config >> "ammo");
                private _isExplosive = getNumber (_ammoConfig >> "explosive") > 0 && {getNumber (_ammoConfig >> "indirectHit") > 0};
                // The same skills that RPG_fnc_initSkillSystem checks when the player fires.
                private _needs = switch (_categoryId) do {
                    // Smoke and chemlights need no training.
                    case "grenades": {[["explosives", [0, 1] select _isExplosive]]};
                    case "explosives": {[["explosives", 2]]};
                    default {
                        private _weaponNeed = [_categoryId] call RPG_fnc_getWeaponSkill;
                        private _isUnderbarrelGrenade = _categoryId isEqualTo primaryWeapon player &&
                            {!(toLower _className in _mainMagazines)} &&
                            {toLower getText (_ammoConfig >> "simulation") isNotEqualTo "shotbullet"};
                        if ((_weaponNeed select 0) isNotEqualTo "explosives" && {_isExplosive || _isUnderbarrelGrenade}) then {
                            [_weaponNeed, ["explosives", 1]]
                        } else {
                            [_weaponNeed]
                        }
                    };
                };
                _needs = _needs select {([_x select 0] call RPG_fnc_getSkillRank) < (_x select 1)};
                {
                    _x params ["_skill", "_requiredRank"];
                    _details = _details + format [
                        "<br/><t color='#EB6B57'>Needs %1 rank %2</t>", RPG_skillNames getOrDefault [_skill, _skill], _requiredRank
                    ];
                } forEach _needs;
                if (!_fits) then {_details = _details + "<br/>No room in your inventory"};
                _items pushBack [
                    _className,
                    getText (_config >> "displayName"),
                    getText (_config >> "picture"),
                    format ["%1 CR", _price],
                    _details,
                    _fits && {_money >= _price},
                    _needs isNotEqualTo []
                ];
            };
        } forEach _magazines;
        _groups pushBack [_categoryId, _label, _items, _icon];
    } forEach _sources;
    _groups
};

private _equipped = ([
    primaryWeapon player, secondaryWeapon player, handgunWeapon player, binocular player,
    uniform player, vest player, backpack player, headgear player, goggles player
] + assignedItems player) apply {toLower _x};

// Attachments are offered for the weapon in the player's hands.
private _heldWeapon = currentWeapon player;
if !(_heldWeapon in [primaryWeapon player, secondaryWeapon player, handgunWeapon player]) then {_heldWeapon = ""};
private _heldName = getText (configFile >> "CfgWeapons" >> _heldWeapon >> "displayName");
private _fitting = [];
private _attached = [];
if (_heldWeapon isNotEqualTo "") then {
    _fitting = (compatibleItems _heldWeapon) apply {toLower _x};
    _attached = (player weaponAccessories _heldWeapon) apply {toLower _x};
};
private _catalogType = ["gear", "vehicle"] select (_type isEqualTo "vehicles");

{
    _x params ["_categoryId", "_label", "_categoryType", "_icon"];
    if (_categoryType isEqualTo _catalogType) then {
        private _items = [];
        {
            _x params ["_className", "_itemCategory", "", "_kind"];
            if (_itemCategory isEqualTo _categoryId && {RPG_clientMerchantUnlocks getOrDefault [_className, false]}) then {
                private _config = switch (_kind) do {
                    case "vehicle": {configFile >> "CfgVehicles" >> _className};
                    case "glasses": {configFile >> "CfgGlasses" >> _className};
                    default {configFile >> "CfgWeapons" >> _className};
                };
                if (isClass _config) then {
                    private _isEquipped = toLower _className in _equipped;
                    private _status = ["", "EQUIPPED"] select _isEquipped;
                    private _enabled = !_isEquipped;
                    private _details = "Unlocked, free to use";
                    if (_categoryId isEqualTo "gear_attachments") then {
                        private _isAttached = toLower _className in _attached;
                        private _fits = toLower _className in _fitting;
                        _enabled = _fits && {!_isAttached};
                        _status = if (_isAttached) then {"ATTACHED"} else {
                            ["", "DOES NOT FIT"] select (_heldWeapon isNotEqualTo "" && {!_fits})
                        };
                        _details = if (_heldWeapon isEqualTo "") then {
                            "Take a weapon in your hands to attach this"
                        } else {
                            format [["Does not fit your %1", "Fits your %1"] select (_fits || {_isAttached}), _heldName]
                        };
                    };
                    if (_kind isEqualTo "weapon" && {_categoryId isNotEqualTo "gear_attachments"}) then {
                        ([_className] call RPG_fnc_getWeaponSkill) params ["_skill", "_requiredRank"];
                        if (([_skill] call RPG_fnc_getSkillRank) < _requiredRank) then {
                            _details = _details + format ["<br/>Needs %1 rank %2", RPG_skillNames getOrDefault [_skill, _skill], _requiredRank];
                        };
                    };
                    _items pushBack [
                        _className,
                        getText (_config >> "displayName"),
                        getText (_config >> "picture"),
                        _status,
                        _details,
                        _enabled
                    ];
                };
            };
        } forEach RPG_merchantCatalog;
        if (_items isNotEqualTo []) then {_groups pushBack [_categoryId, _label, _items, _icon]};
    };
} forEach RPG_merchantCategoryDefinitions;

_groups
