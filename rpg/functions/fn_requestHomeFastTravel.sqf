// Server: fast travels the requesting player to an owned home.
params [["_homeId", ""]];

if (!isServer || {_homeId isEqualTo ""}) exitWith {[false, "A home ID is required."]};
private _requestOwner = remoteExecutedOwner;
private _player = objNull;
if (_requestOwner <= 0 && {hasInterface}) then {
    _player = player;
} else {
    private _playerIndex = allPlayers findIf {owner _x isEqualTo _requestOwner};
    if (_playerIndex >= 0) then {_player = allPlayers select _playerIndex};
};
if (isNull _player || {!alive _player} || {_player getVariable ["RPG_isDowned", false]}) exitWith {
    [false, "Fast travel is unavailable."] remoteExecCall ["RPG_fnc_homeFastTravelResult", 0];
};
if (!(RPG_ownedHomes getOrDefault [_homeId, false])) exitWith {
    [false, "The home is not owned."] remoteExecCall ["RPG_fnc_homeFastTravelResult", _player];
};

private _record = RPG_homes getOrDefault [_homeId, []];
if (_record isEqualTo []) exitWith {[false, "Unknown home."] remoteExecCall ["RPG_fnc_homeFastTravelResult", _player]};
private _position = _record select 2;

private _vehicle = vehicle _player;
if (_vehicle isEqualTo _player) then {
    _player setPosATL _position;
} else {
    if ((driver _vehicle) isEqualTo _player) then {
        _vehicle setPosATL _position;
    } else {
        _player setPosATL _position;
    };
};
[true, format ["Fast travelled to %1.", _record select 1]] remoteExecCall ["RPG_fnc_homeFastTravelResult", _player];
