// Client: opens the merchant window.
params [["_merchant", objNull], ["_categories", []]];

if (!hasInterface || {isNull _merchant} || {_categories isEqualTo []}) exitWith {};

uiNamespace setVariable ["RPG_merchantMenuOpen", true];
uiNamespace setVariable ["RPG_merchantMenuMerchant", _merchant];
uiNamespace setVariable ["RPG_merchantMenuCategories", _categories];
uiNamespace setVariable ["RPG_merchantMenuItem", ""];

closeDialog 0;
createDialog "RPG_MerchantMenu";
private _display = findDisplay 9480;
if (isNull _display) exitWith {};

(_display displayCtrl 9481) ctrlSetText (toUpper (_merchant getVariable ["RPG_merchantName", "Merchant"]));
(_display displayCtrl 9486) ctrlSetText "UNLOCK";

private _amber = [0.95, 0.68, 0.27, 1];
private _rows = [["All offered", "", "rpg\ui\images\page_overview_ca.paa", _amber]];
{
    _x params ["_categoryId", "_label", "", "_icon"];
    if (_categoryId in _categories) then {
        _rows pushBack [_label, _categoryId, _icon, _amber];
        // One more row for each equipped weapon, with only the attachments that fit it.
        if (_categoryId isEqualTo "gear_attachments") then {
            {
                _x params ["_weapon", "_weaponName"];
                _rows pushBack [format ["For your %1", _weaponName], "fits:" + _weapon, _icon, _amber];
            } forEach ([] call RPG_fnc_getWeaponFits);
        };
    };
} forEach RPG_merchantCategoryDefinitions;
[_display displayCtrl 9482, _rows] call RPG_fnc_fillShopList;
[] call RPG_fnc_refreshMerchantMenu;
