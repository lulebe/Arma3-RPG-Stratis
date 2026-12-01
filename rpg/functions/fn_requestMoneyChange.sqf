params [
    ["_operation", "", [""]],
    ["_amount", 0, [0]],
    ["_transactionId", "", [""]]
];

if (!isServer) exitWith {};

private _requestOwner = remoteExecutedOwner;
if (_requestOwner <= 0) exitWith {};

private _playerIndex = allPlayers findIf {owner _x isEqualTo _requestOwner};
if (_playerIndex < 0) exitWith {};
private _unit = allPlayers select _playerIndex;
private _characterId = _unit getVariable ["RPG_characterId", ""];
private _result = [false, "Invalid money change request."];

if !(_operation in ["add", "remove"]) then {
    _result = [false, "Unknown money operation."];
} else {
    if (
        _characterId isEqualTo "" ||
        {_transactionId isEqualTo ""} ||
        {(count _transactionId) > 128} ||
        {_amount <= 0} ||
        {(floor _amount) isNotEqualTo _amount}
    ) then {
        _result = [false, "A character, positive whole amount, and valid transaction id are required."];
    } else {
        private _signedAmount = if (_operation isEqualTo "add") then {
            _amount
        } else {
            -_amount
        };
        private _scopedTransactionId = format [
            "client-money:%1:%2",
            _characterId,
            _transactionId
        ];
        _result = [
            _characterId,
            _signedAmount,
            _scopedTransactionId
        ] call RPG_fnc_adjustMoney;
    };
};

if (_requestOwner isEqualTo 2 && {hasInterface}) then {
    [_operation, _result] call RPG_fnc_moneyChangeResult;
} else {
    [_operation, _result] remoteExecCall ["RPG_fnc_moneyChangeResult", _requestOwner];
};
