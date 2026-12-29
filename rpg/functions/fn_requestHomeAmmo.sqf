// Server: sells one magazine, grenade or explosive at a home ammunition terminal.
params [["_terminal", objNull], ["_magazine", ""], ["_player", objNull]];

if (!isServer || {isNull _terminal} || {isNull _player}) exitWith {};
if !(RPG_ownedHomes getOrDefault [_terminal getVariable ["RPG_homeTerminalId", ""], false]) exitWith {};

private _config = configFile >> "CfgMagazines" >> _magazine;
if (!isClass _config) exitWith {
    ["This item does not exist."] remoteExecCall ["RPG_fnc_homeTerminalResult", _player];
};
private _characterId = [_player] call RPG_fnc_getCharacterId;
private _character = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
private _price = [_magazine] call RPG_fnc_getAmmoPrice;
if (([_character, "money", 0] call RPG_fnc_characterRecordGet) < _price) exitWith {
    ["Not enough money."] remoteExecCall ["RPG_fnc_homeTerminalResult", _player];
};

[_characterId, -_price] call RPG_fnc_adjustMoney;
[
    format ["Bought %1 for %2 CR.", getText (_config >> "displayName"), _price],
    _magazine
] remoteExecCall ["RPG_fnc_homeTerminalResult", _player];
