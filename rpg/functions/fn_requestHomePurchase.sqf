// Server: purchases a shared home for the requesting character.
params [["_homeId", ""], ["_player", objNull]];

if (!isServer || {_homeId isEqualTo ""}) exitWith {[false, "A home ID is required."]};
if (isNull _player) exitWith {[false, "A player is required."]};

private _logic = RPG_homeLogicObjects getOrDefault [_homeId, objNull];
if (isNull _logic || {_player distance _logic > RPG_homePurchaseRadius}) exitWith {
    [false, "You are too far from the home."] remoteExecCall ["RPG_fnc_homePurchaseResult", _player];
};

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

private _price = _record select 3;
private _character = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
private _balance = [_character, "money", 0] call RPG_fnc_characterRecordGet;
if (_balance < _price) exitWith {
    [false, "Not enough money."] remoteExecCall ["RPG_fnc_homePurchaseResult", _player];
};

[_characterId, -_price] call RPG_fnc_adjustMoney;
RPG_ownedHomes set [_homeId, true];

if (!isNull _logic) then {
    [_logic] remoteExecCall ["RPG_fnc_removeHomeScrollAction", 0, true];
    private _sphere = _logic getVariable ["RPG_homeSphere", objNull];
    if (!isNull _sphere) then {
        private _rgb = RPG_homeOwnedSphereColor;
        _sphere setObjectTextureGlobal [
            0,
            format ["#(argb,8,8,3)color(%1,%2,%3,1,co)", _rgb select 0, _rgb select 1, _rgb select 2]
        ];
    };
};

[_homeId] call RPG_fnc_refreshHomeMarkers;
[] call RPG_fnc_refreshHomeTerminals;
[] call RPG_fnc_markCampaignDirty;
[true, format ["Purchased %1.", _record select 1]] remoteExecCall ["RPG_fnc_homePurchaseResult", _player];
