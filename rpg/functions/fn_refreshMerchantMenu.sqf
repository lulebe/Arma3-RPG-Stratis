// Client: rebuilds the merchant item list for the selected category.
if (!hasInterface) exitWith {};

private _display = findDisplay 9480;
if (isNull _display) exitWith {};

private _categories = uiNamespace getVariable ["RPG_merchantMenuCategories", []];
private _merchant = uiNamespace getVariable ["RPG_merchantMenuMerchant", objNull];
private _categoryList = _display displayCtrl 9482;
private _categoryId = _categoryList lbData (lbCurSel _categoryList);

// Attachments that fit an equipped weapon. A row "fits:<weapon class>" shows only those of that weapon.
private _weaponFits = [] call RPG_fnc_getWeaponFits;
private _onlyFitting = (_categoryId select [0, 5]) isEqualTo "fits:";
if (_onlyFitting) then {
    private _weapon = _categoryId select [5];
    _weaponFits = _weaponFits select {(_x select 0) isEqualTo _weapon};
    _categoryId = "gear_attachments";
};
private _fitting = [];
{_fitting append (_x select 2)} forEach _weaponFits;

private _rows = [];
{
    private _categoryDefinition = _x;
    private _catalogCategory = _categoryDefinition select 0;
    if (
        (_catalogCategory in _categories) &&
        {_categoryId isEqualTo "" || {_catalogCategory isEqualTo _categoryId}}
    ) then {
        private _categoryRows = [];
        {
            private _record = _x;
            _record params ["_className", "_recordCategory", "_price", "_kind"];
            private _isAttachment = _recordCategory isEqualTo "gear_attachments";
            private _fits = _isAttachment && {toLower _className in _fitting};
            if (_recordCategory isEqualTo _catalogCategory && {_fits || {!_onlyFitting}}) then {
                private _config = switch (_kind) do {
                    case "vehicle": {configFile >> "CfgVehicles" >> _className};
                    case "glasses": {configFile >> "CfgGlasses" >> _className};
                    default {configFile >> "CfgWeapons" >> _className};
                };
                if (isClass _config) then {
                    private _name = getText (_config >> "displayName");
                    if (_name isEqualTo "") then {_name = _className};
                    private _picture = getText (_config >> "picture");
                    if (_picture isEqualTo "") then {_picture = "\A3\ui_f\data\gui\cfg\iconitems\item_ca.paa"};
                    private _effectivePrice = [_merchant, _price] call RPG_fnc_getMerchantPrice;
                    // 1 puts attachments that fit no equipped weapon behind the others.
                    private _order = [0, 1] select (_isAttachment && {!_fits} && {_weaponFits isNotEqualTo []});
                    _categoryRows pushBack [_order, _effectivePrice, _name, _className, _picture];
                };
            };
        } forEach RPG_merchantCatalog;
        // Fitting attachments first, then cheapest first; items with the same price are ordered by name.
        _categoryRows sort true;
        _rows append _categoryRows;
    };
} forEach RPG_merchantCategoryDefinitions;

private _unlocked = missionNamespace getVariable ["RPG_clientMerchantUnlocks", createHashMap];
private _character = missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew];
private _balance = [_character, "money", 0] call RPG_fnc_characterRecordGet;
(_display displayCtrl 9488) ctrlSetText format ["%1 CR", _balance toFixed 0];

_rows = _rows apply {
    _x params ["_order", "_price", "_name", "_className", "_picture"];
    private _isUnlocked = _unlocked getOrDefault [_className, false];
    private _color = switch (true) do {
        case _isUnlocked: {[0.52, 0.84, 0.5, 1]};
        case (_price > _balance): {[0.92, 0.42, 0.34, 1]};
        default {[0.98, 0.78, 0.38, 1]};
    };
    private _status = if (_isUnlocked) then {"UNLOCKED"} else {format ["%1 CR", _price toFixed 0]};
    // Grey: an attachment that fits no equipped weapon. It can still be bought.
    private _textColor = [[], [0.52, 0.56, 0.53, 1]] select _order;
    [_name, _className, _picture, [1, 1, 1, 1], _status, _color, _textColor]
};
[
    _display displayCtrl 9483, _rows, "No items available", uiNamespace getVariable ["RPG_merchantMenuItem", ""]
] call RPG_fnc_fillShopList;
[] call RPG_fnc_selectMerchantItem;
