private _arguments = _this;
private _firstArgument = _arguments param [0, objNull];
private _isServerCall = isServer && {_firstArgument isEqualType ""};
if (!_isServerCall) exitWith {
    _arguments params [
        ["_amount", 0, [0]],
        ["_transactionId", "", [""]]
    ];

    if (
        _amount <= 0 ||
        {(floor _amount) isNotEqualTo _amount} ||
        {_transactionId isEqualTo ""}
    ) exitWith {
        [false, "A positive whole amount and transaction id are required."]
    };
    if (
        (missionNamespace getVariable ["RPG_clientCharacterId", ""]) isEqualTo "" ||
        {!(missionNamespace getVariable ["RPG_clientStateReceived", false])}
    ) exitWith {
        [false, "Character data is not ready."]
    };

    ["remove", _amount, _transactionId] remoteExecCall ["RPG_fnc_requestMoneyChange", 2];
    [true, "Money removal requested; the server will confirm the result."]
};

_arguments params [
    ["_characterId", "", [""]],
    ["_amount", 0, [0]],
    ["_transactionId", "", [""]]
];
if (
    _amount <= 0 ||
    {(floor _amount) isNotEqualTo _amount} ||
    {_transactionId isEqualTo ""}
) exitWith {
    [false, "A character, positive whole amount, and transaction id are required."]
};

[_characterId, -_amount, _transactionId] call RPG_fnc_adjustMoney
