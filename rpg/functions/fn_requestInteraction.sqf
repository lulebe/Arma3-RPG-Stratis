// Server: runs an interaction option requested by a player.
params [
    ["_object", objNull, [objNull]],
    ["_optionId", "", [""]],
    ["_localCaller", objNull, [objNull]]
];

if (!isServer) exitWith {};

private _requestOwner = remoteExecutedOwner;
private _playerUnit = objNull;
if (_requestOwner > 0) then {
    private _playerIndex = allPlayers findIf {owner _x isEqualTo _requestOwner};
    if (_playerIndex >= 0) then {
        _playerUnit = allPlayers select _playerIndex;
    };
} else {
    if (hasInterface && {!isNull _localCaller} && {_localCaller isEqualTo player}) then {
        _playerUnit = _localCaller;
    };
};
if (
    isNull _playerUnit ||
    {!alive _playerUnit} ||
    {_playerUnit getVariable ["RPG_isDowned", false]} ||
    {isNull _object} ||
    {(_playerUnit distance _object) > RPG_interactDistance} ||
    {_object isKindOf "CAManBase" && {!alive _object}}
) exitWith {};

private _listed = (_object getVariable ["RPG_interactions", []]) findIf {(_x select 0) isEqualTo _optionId};
private _entry = (_object getVariable ["RPG_interactionHandlers", createHashMap]) getOrDefault [_optionId, []];
if (_listed < 0 || {_entry isEqualTo []}) exitWith {};

[_object, _playerUnit, _entry] spawn {
    params ["_object", "_playerUnit", "_entry"];
    _entry params ["_handler", "_args"];
    [_object, _playerUnit, _args] call _handler;
};
