// Client: updates the selected merchant item preview.
if (!hasInterface) exitWith {};

private _display = findDisplay 9480;
if (isNull _display) exitWith {};

private _itemList = _display displayCtrl 9483;
private _index = lbCurSel _itemList;
if (_index < 0) exitWith {};

private _className = _itemList lbData _index;
if (_className isEqualTo "") exitWith {};

private _catalogIndex = RPG_merchantCatalog findIf {(_x select 0) isEqualTo _className};
if (_catalogIndex < 0) exitWith {};

private _record = RPG_merchantCatalog select _catalogIndex;
_record params ["_className", "_categoryId", "_price", "_kind"];

private _config = switch (_kind) do {
    case "vehicle": {configFile >> "CfgVehicles" >> _className};
    case "glasses": {configFile >> "CfgGlasses" >> _className};
    default {configFile >> "CfgWeapons" >> _className};
};
private _name = if (isClass _config) then {getText (_config >> "displayName")} else {_className};
private _picture = if (isClass _config) then {getText (_config >> "picture")} else {""};
(_display displayCtrl 9489) ctrlSetText _name;
(_display displayCtrl 9484) ctrlSetText _picture;

private _merchant = uiNamespace getVariable ["RPG_merchantMenuMerchant", objNull];
private _effectivePrice = [_merchant, _price] call RPG_fnc_getMerchantPrice;

private _unlocked = (missionNamespace getVariable ["RPG_clientMerchantUnlocks", createHashMap]) getOrDefault [_className, false];
if (_unlocked) then {
    (_display displayCtrl 9485) ctrlSetStructuredText (text "CAMPAIGN UNLOCKED");
} else {
    (_display displayCtrl 9485) ctrlSetStructuredText (composeText [
        text "PRICE", lineBreak,
        text format ["¤%1", _effectivePrice]
    ]);
};

private _character = missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew];
private _balance = [_character, "money", 0] call RPG_fnc_characterRecordGet;
private _buyButton = _display displayCtrl 9486;
_buyButton ctrlEnable (!_unlocked && {_balance >= _effectivePrice});
uiNamespace setVariable ["RPG_merchantMenuItem", _className];
