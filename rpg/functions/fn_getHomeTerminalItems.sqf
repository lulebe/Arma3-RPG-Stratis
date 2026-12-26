// Client: lists what a home terminal offers the player right now.
// Returns [[categoryId, label, [[className, name, picture, status, details, enabled], ...]], ...].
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
                    _weaponMagazines
                ];
            };
        };
    } forEach [primaryWeapon player, secondaryWeapon player, handgunWeapon player, binocular player];
    _sources append RPG_ammoStock;

    {
        _x params ["_categoryId", "_label", "_magazines"];
        private _items = [];
        {
            private _config = configFile >> "CfgMagazines" >> _x;
            if (isClass _config) then {
                private _className = configName _config;
                private _price = [_className] call RPG_fnc_getAmmoPrice;
                private _count = {_x isEqualTo toLower _className} count _carried;
                private _fits = player canAdd _className;
                private _details = format ["¤%1 each<br/>You carry %2", _price, _count];
                if (_categoryId isEqualTo "explosives" && {(["explosives"] call RPG_fnc_getSkillRank) < 1}) then {
                    _details = _details + format ["<br/>Needs %1 training", RPG_skillNames get "explosives"];
                };
                if (!_fits) then {_details = _details + "<br/>No room in your inventory"};
                _items pushBack [
                    _className,
                    getText (_config >> "displayName"),
                    getText (_config >> "picture"),
                    format ["¤%1", _price],
                    _details,
                    _fits && {_money >= _price}
                ];
            };
        } forEach _magazines;
        _groups pushBack [_categoryId, _label, _items];
    } forEach _sources;
    _groups
};

private _equipped = ([
    primaryWeapon player, secondaryWeapon player, handgunWeapon player, binocular player,
    uniform player, vest player, backpack player, headgear player, goggles player
] + assignedItems player) apply {toLower _x};
private _catalogType = ["gear", "vehicle"] select (_type isEqualTo "vehicles");

{
    _x params ["_categoryId", "_label", "_categoryType"];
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
                    private _details = "Unlocked, free to use";
                    if (_kind isEqualTo "weapon") then {
                        private _skill = [_className] call RPG_fnc_getWeaponSkill;
                        if (_skill isNotEqualTo "" && {([_skill] call RPG_fnc_getSkillRank) < 1}) then {
                            _details = _details + format ["<br/>Needs %1 training", RPG_skillNames getOrDefault [_skill, _skill]];
                        };
                    };
                    _items pushBack [
                        _className,
                        getText (_config >> "displayName"),
                        getText (_config >> "picture"),
                        ["", "EQUIPPED"] select _isEquipped,
                        _details,
                        !_isEquipped
                    ];
                };
            };
        } forEach RPG_merchantCatalog;
        if (_items isNotEqualTo []) then {_groups pushBack [_categoryId, _label, _items]};
    };
} forEach RPG_merchantCategoryDefinitions;

_groups
