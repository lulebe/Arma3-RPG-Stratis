// Client: refreshes merchant categories and the current item list.
if (!hasInterface) exitWith {};

private _display = findDisplay 9480;
if (isNull _display) exitWith {};

private _categories = uiNamespace getVariable ["RPG_merchantMenuCategories", []];
private _merchant = uiNamespace getVariable ["RPG_merchantMenuMerchant", objNull];
private _categoryList = _display displayCtrl 9482;
private _previousCategory = uiNamespace getVariable ["RPG_merchantMenuCategory", ""];

lbClear _categoryList;
private _allRow = _categoryList lbAdd "ALL OFFERED";
_categoryList lbSetData [_allRow, ""];
private _newCategoryIndex = 0;

{
    private _categoryId = _x;
    private _definitionIndex = RPG_merchantCategoryDefinitions findIf {(_x select 0) isEqualTo _categoryId};
    if (_definitionIndex >= 0) then {
        private _definition = RPG_merchantCategoryDefinitions select _definitionIndex;
        private _row = _categoryList lbAdd (_definition select 1);
        _categoryList lbSetData [_row, _categoryId];
        if (_categoryId isEqualTo _previousCategory) then {_newCategoryIndex = _row};
    };
} forEach _categories;

_categoryList lbSetCurSel (if (_previousCategory isEqualTo "") then {0} else {_newCategoryIndex});
private _categoryIndex = lbCurSel _categoryList;
private _categoryId = if (_categoryIndex >= 0) then {_categoryList lbData _categoryIndex} else {""};
uiNamespace setVariable ["RPG_merchantMenuCategory", _categoryId];

private _itemList = _display displayCtrl 9483;
lbClear _itemList;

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
            if (_recordCategory isEqualTo _catalogCategory) then {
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
                    private _familyKey = "";
                    private _familyParts = _className splitString "_";
                    if (_familyParts isNotEqualTo []) then {
                        private _familyIndex = 0;
                        private _familyPrefix = _familyParts select 0;
                        if (_familyPrefix in ["SMG", "LMG", "MMG"]) then {
                            _familyIndex = 0;
                        } else {
                            if (_familyPrefix in ["arifle", "srifle", "hgun", "launch", "U", "V", "H", "B"]) then {
                            _familyIndex = 1;
                            };
                        };
                        if (_familyIndex < count _familyParts) then {
                            _familyKey = _familyParts select _familyIndex;
                        };
                    };
                    _familyKey = _familyKey select [0, count _familyKey];
                    private _letters = "";
                    {
                        if ((_x >= 65 && {_x <= 90}) || {_x >= 97 && {_x <= 122}}) then {
                            _letters = _letters + (toString [_x]);
                        };
                    } forEach (toArray _familyKey);
                    if (_letters isEqualTo "") then {_letters = _familyKey};
                    _categoryRows pushBack [_letters, _effectivePrice, _name, _className, _picture];
                };
            };
        } forEach RPG_merchantCatalog;
        _categoryRows sort true;
        _rows append _categoryRows;
    };
} forEach RPG_merchantCategoryDefinitions;

private _unlocked = missionNamespace getVariable ["RPG_clientMerchantUnlocks", createHashMap];
private _character = missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew];
private _balance = [_character, "money", 0] call RPG_fnc_characterRecordGet;
(_display displayCtrl 9488) ctrlSetText format ["CREDITS  ¤%1", _balance];

{
    _x params ["", "_price", "_name", "_className", "_picture"];
    private _status = if (_unlocked getOrDefault [_className, false]) then {
        "UNLOCKED"
    } else {
        format ["¤%1", _price]
    };
    private _row = _itemList lbAdd format ["%1  /  %2", _name, _status];
    _itemList lbSetData [_row, _className];
    _itemList lbSetPicture [_row, _picture];
} forEach _rows;

if (_rows isEqualTo []) then {
    _itemList lbAdd "No items available";
};
if (lbSize _itemList > 0) then {_itemList lbSetCurSel 0};
[] call RPG_fnc_selectMerchantItem;
