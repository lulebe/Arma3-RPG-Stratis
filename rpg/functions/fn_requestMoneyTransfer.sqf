// Server: sends money from the requesting player to another player. The sender is always the player
// whose machine made the request, never a value the client passes.
params [["_toCharacterId", ""], ["_amount", 0]];

if (!isServer) exitWith {};

private _requestOwner = remoteExecutedOwner;
private _sender = objNull;
if (_requestOwner <= 0 && {hasInterface}) then {
    _sender = player;
} else {
    private _playerIndex = allPlayers findIf {owner _x isEqualTo _requestOwner};
    if (_playerIndex >= 0) then {_sender = allPlayers select _playerIndex};
};
if (isNull _sender) exitWith {};

private _fromCharacterId = [_sender] call RPG_fnc_getCharacterId;
private _result = [_fromCharacterId, _toCharacterId, _amount] call RPG_fnc_transferMoney;

if (_result select 0) then {
    private _recipient = allPlayers select (allPlayers findIf {
        ([_x] call RPG_fnc_getCharacterId) isEqualTo _toCharacterId
    });
    _result = [true, format ["Sent %1 CR to %2.", _amount toFixed 0, name _recipient]];
    diag_log format ["[RPG] Character '%1' sent %2 money to '%3'.", _fromCharacterId, _amount toFixed 0, _toCharacterId];

    private _notice = [name _sender, _amount];
    if (local _recipient) then {
        _notice call RPG_fnc_moneyReceived;
    } else {
        _notice remoteExecCall ["RPG_fnc_moneyReceived", _recipient];
    };
};

if (local _sender) then {
    _result call RPG_fnc_moneyTransferResult;
} else {
    _result remoteExecCall ["RPG_fnc_moneyTransferResult", _sender];
};
