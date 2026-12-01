// Server: receives the answer a player clicked in the dialogue window.
// "__resync" asks for the window to be rebuilt after it was closed unexpectedly.
params [["_optionId", "", [""]], ["_localCaller", objNull, [objNull]]];

if (!isServer) exitWith {};

private _requestOwner = remoteExecutedOwner;
private _player = objNull;
if (_requestOwner > 0) then {
    private _playerIndex = allPlayers findIf {owner _x isEqualTo _requestOwner};
    if (_playerIndex >= 0) then {
        _player = allPlayers select _playerIndex;
    };
} else {
    if (hasInterface && {!isNull _localCaller} && {_localCaller isEqualTo player}) then {
        _player = _localCaller;
    };
};
if (isNull _player) exitWith {};

private _session = _player getVariable ["RPG_dialogueSession", 0];
if !(_session isEqualType createHashMap) exitWith {};

if (_optionId isEqualTo "__resync") exitWith {
    ["open", [_player, [_session get "npc"] call RPG_fnc_getDialogueName]] remoteExecCall ["RPG_fnc_dialogueClientEvent", _player];
    private _options = _session get "options";
    if (_options isNotEqualTo []) then {
        ["choices", [_player, _session getOrDefault ["prompt", ""], _options]] remoteExecCall ["RPG_fnc_dialogueClientEvent", _player];
    };
};

private _option = (_session get "options") findIf {(_x select 0) isEqualTo _optionId && {_x select 2}};
if (_option >= 0 && {!(_session containsKey "answer")}) then {
    _session set ["answer", _optionId];
};
