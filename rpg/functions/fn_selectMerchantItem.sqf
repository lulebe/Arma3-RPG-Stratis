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
// Vehicles have a large preview picture, other things only the one from the inventory.
private _picture = getText (_config >> "editorPreview");
if (_picture isEqualTo "" || {_kind isNotEqualTo "vehicle"} || {_categoryId isEqualTo "gear_backpack"}) then {
    _picture = getText (_config >> "picture");
};
(_display displayCtrl 9484) ctrlSetText _picture;
private _nameText = text _name;
_nameText setAttributes ["font", "RobotoCondensedBold", "color", "#FAF5D4"];
(_display displayCtrl 9489) ctrlSetStructuredText composeText [_nameText];

private _merchant = uiNamespace getVariable ["RPG_merchantMenuMerchant", objNull];
private _effectivePrice = [_merchant, _price] call RPG_fnc_getMerchantPrice;
private _unlocked = (missionNamespace getVariable ["RPG_clientMerchantUnlocks", createHashMap]) getOrDefault [_className, false];
private _character = missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew];
private _balance = [_character, "money", 0] call RPG_fnc_characterRecordGet;
private _canPay = _balance >= _effectivePrice;

private _priceText = text (if (_unlocked) then {"UNLOCKED"} else {format ["%1 CR", _effectivePrice toFixed 0]});
_priceText setAttributes [
    "font", "RobotoCondensedBold", "size", "1.4",
    "color", if (_unlocked) then {"#85D680"} else {["#EB6B57", "#FAC761"] select _canPay}
];
private _lines = [_priceText, lineBreak];
if (!_unlocked && !_canPay) then {
    _lines append [text format ["You need %1 CR more.", (_effectivePrice - _balance) toFixed 0], lineBreak];
};
if (_kind isEqualTo "weapon" && {_categoryId isNotEqualTo "gear_attachments"}) then {
    ([_className] call RPG_fnc_getWeaponSkill) params ["_skill", "_requiredRank"];
    if (([_skill] call RPG_fnc_getSkillRank) < _requiredRank) then {
        _lines append [text format ["Needs %1 rank %2.", RPG_skillNames getOrDefault [_skill, _skill], _requiredRank], lineBreak];
    };
};
if (_categoryId isEqualTo "gear_attachments") then {
    private _weaponFits = [] call RPG_fnc_getWeaponFits;
    private _weaponNames = (_weaponFits select {toLower _className in (_x select 2)}) apply {_x select 1};
    private _fitText = text (if (_weaponNames isEqualTo []) then {
        "Does not fit your equipped weapons."
    } else {
        format ["Fits your %1.", _weaponNames joinString " and "]
    });
    _fitText setAttributes ["color", ["#85D680", "#A8B0AA"] select (_weaponNames isEqualTo [])];
    _lines append [_fitText, lineBreak];
};
_lines pushBack text "Once unlocked, it is free at the terminals of your homes.";
(_display displayCtrl 9485) ctrlSetStructuredText composeText _lines;
(_display displayCtrl 9486) ctrlEnable (!_unlocked && _canPay);

// The result of a purchase stays until another item is selected.
if ((uiNamespace getVariable ["RPG_merchantMenuItem", ""]) isNotEqualTo _className) then {
    (_display displayCtrl 9480) ctrlSetStructuredText text "";
};
uiNamespace setVariable ["RPG_merchantMenuItem", _className];
