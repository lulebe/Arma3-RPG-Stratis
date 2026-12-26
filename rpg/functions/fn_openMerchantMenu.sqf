// Client: opens the compact merchant purchase dialog.
params [["_merchant", objNull], ["_categories", []]];

if (!hasInterface || {isNull _merchant} || {_categories isEqualTo []}) exitWith {};

uiNamespace setVariable ["RPG_merchantMenuOpen", true];
uiNamespace setVariable ["RPG_merchantMenuMerchant", _merchant];
uiNamespace setVariable ["RPG_merchantMenuCategories", _categories];
uiNamespace setVariable ["RPG_merchantMenuCategory", ""];

closeDialog 0;
createDialog "RPG_MerchantMenu";
private _display = findDisplay 9480;
if (isNull _display) exitWith {};

(_display displayCtrl 9481) ctrlSetText (_merchant getVariable ["RPG_merchantName", "Merchant"]);
[] call RPG_fnc_refreshMerchantMenu;
