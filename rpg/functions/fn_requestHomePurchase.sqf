// Server: purchases a shared home for the requesting character.
params [["_homeId", ""], ["_player", objNull]];

if (!isServer || {_homeId isEqualTo ""}) exitWith {[false, "A home ID is required."]};
if (isNull _player) exitWith {[false, "A player is required."]};

private _record = RPG_homes getOrDefault [_homeId, []];
if (_record isEqualTo []) exitWith {
    [false, "Unknown home."] remoteExecCall ["RPG_fnc_homePurchaseResult", _player];
};
if (RPG_ownedHomes getOrDefault [_homeId, false]) exitWith {
    [false, "Home already owned."] remoteExecCall ["RPG_fnc_homePurchaseResult", _player];
};

private _characterId = [_player] call RPG_fnc_getCharacterId;
if (_characterId isEqualTo "") exitWith {
    [false, "Character is not initialized."] remoteExecCall ["RPG_fnc_homePurchaseResult", _player];
};

private _price = [_record select 3, _characterId] call RPG_fnc_getHomePrice;
private _character = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
private _balance = [_character, "money", 0] call RPG_fnc_characterRecordGet;
if (_balance < _price) exitWith {
    [false, "Not enough money."] remoteExecCall ["RPG_fnc_homePurchaseResult", _player];
};

[_characterId, -_price] call RPG_fnc_adjustMoney;
[_homeId] call RPG_fnc_giveHome;
[true, format ["Purchased %1.", _record select 1]] remoteExecCall ["RPG_fnc_homePurchaseResult", _player];
