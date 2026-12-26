// Client: opens the compact merchant purchase dialog.
params [["_merchant", objNull], ["_categories", []]];

if (!hasInterface || {isNull _merchant} || {_categories isEqualTo []}) exitWith {};

uiNamespace setVariable ["RPG_merchantMenuOpen", true];
uiNamespace setVariable ["RPG_merchantMenuMerchant", _merchant];
uiNamespace setVariable ["RPG_merchantMenuCategories", _categories];

closeDialog 0;
createDialog "RPG_MerchantMenu";
private _display = findDisplay 9480;
if (isNull _display) exitWith {};

(_display displayCtrl 9481) ctrlSetText (_merchant getVariable ["RPG_merchantName", "Merchant"]);

private _categoryList = _display displayCtrl 9482;
private _row = _categoryList lbAdd "ALL OFFERED";
_categoryList lbSetData [_row, ""];
{
    _x params ["_categoryId", "_label"];
    if (_categoryId in _categories) then {
        _row = _categoryList lbAdd _label;
        _categoryList lbSetData [_row, _categoryId];
    };
} forEach RPG_merchantCategoryDefinitions;
_categoryList lbSetCurSel 0;
[] call RPG_fnc_refreshMerchantMenu;
