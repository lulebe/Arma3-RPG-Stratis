// Client: requests a campaign-unlock purchase from the merchant.
if (!hasInterface) exitWith {};

private _merchant = uiNamespace getVariable ["RPG_merchantMenuMerchant", objNull];
private _itemId = uiNamespace getVariable ["RPG_merchantMenuItem", ""];
if (isNull _merchant || {_itemId isEqualTo ""}) exitWith {};

[_merchant, _itemId] remoteExecCall ["RPG_fnc_requestMerchantPurchase", 2];
