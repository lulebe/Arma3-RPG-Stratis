// Server: validates and completes a purchase. The item is unlocked only for the player who bought it.
params [["_merchant", objNull], ["_itemId", ""]];

if (!isServer || {isNull _merchant} || {_itemId isEqualTo ""}) exitWith {
    [false, "Invalid purchase."] remoteExecCall ["RPG_fnc_merchantPurchaseResult", 0];
};

private _requestOwner = remoteExecutedOwner;
private _player = objNull;
if (_requestOwner <= 0 && {hasInterface}) then {
    _player = player;
} else {
    private _playerIndex = allPlayers findIf {owner _x isEqualTo _requestOwner};
    if (_playerIndex >= 0) then {_player = allPlayers select _playerIndex};
};
if (isNull _player) exitWith {
    [false, "Invalid player."] remoteExecCall ["RPG_fnc_merchantPurchaseResult", 0];
};

if (!alive _player || {_player distance _merchant > RPG_interactDistance}) exitWith {
    [false, "You are too far away."] remoteExecCall ["RPG_fnc_merchantPurchaseResult", _player];
};

private _categories = _merchant getVariable ["RPG_merchantCategories", []];
private _catalogIndex = RPG_merchantCatalog findIf {(_x select 0) isEqualTo _itemId};
if (_catalogIndex < 0) exitWith {
    [false, "This item does not exist."] remoteExecCall ["RPG_fnc_merchantPurchaseResult", _player];
};
private _record = RPG_merchantCatalog select _catalogIndex;
_record params ["_className", "_categoryId", "_price", "_kind"];
if (!(_categoryId in _categories)) exitWith {
    [false, "This merchant does not sell that item."] remoteExecCall ["RPG_fnc_merchantPurchaseResult", _player];
};
private _characterId = [_player] call RPG_fnc_getCharacterId;
if (_characterId isEqualTo "") exitWith {
    [false, "Your character is not initialized."] remoteExecCall ["RPG_fnc_merchantPurchaseResult", _player];
};
private _unlocks = RPG_merchantUnlocks getOrDefault [_characterId, []];
if (_itemId in _unlocks) exitWith {
    [false, "You have already unlocked this item."] remoteExecCall ["RPG_fnc_merchantPurchaseResult", _player];
};
private _character = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
private _balance = [_character, "money", 0] call RPG_fnc_characterRecordGet;
private _effectivePrice = [_merchant, _price, _characterId] call RPG_fnc_getMerchantPrice;
if (_balance < _effectivePrice) exitWith {
    [false, "Not enough money."] remoteExecCall ["RPG_fnc_merchantPurchaseResult", _player];
};

[_characterId, -_effectivePrice] call RPG_fnc_adjustMoney;
_unlocks pushBack _itemId;
RPG_merchantUnlocks set [_characterId, _unlocks];
[_characterId] call RPG_fnc_markCampaignDirty;

private _name = _itemId;
private _config = switch (_kind) do {
    case "vehicle": {configFile >> "CfgVehicles" >> _itemId};
    case "glasses": {configFile >> "CfgGlasses" >> _itemId};
    default {configFile >> "CfgWeapons" >> _itemId};
};
if (isClass _config) then {_name = getText (_config >> "displayName")};
[true, format ["Unlocked %1.", _name]] remoteExecCall ["RPG_fnc_merchantPurchaseResult", _player];
