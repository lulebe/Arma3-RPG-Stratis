params [
    ["_fromCharacterId", "", [""]],
    ["_toCharacterId", "", [""]],
    ["_amount", 0, [0]],
    ["_transactionId", "", [""]]
];

if (!isServer) exitWith {[false, "Money transfers can only be processed by the server."]};
if (_fromCharacterId isEqualTo "" || {_toCharacterId isEqualTo ""} ||
    {_fromCharacterId isEqualTo _toCharacterId} || {_transactionId isEqualTo ""} ||
    {_amount <= 0} || {(floor _amount) isNotEqualTo _amount}) exitWith {
    [false, "A valid sender, recipient, positive whole amount, and transaction id are required."]
};
if !(isNil {RPG_transactionIds get _transactionId}) exitWith {
    [false, "This transfer was already applied."]
};

private _fromIndex = allPlayers findIf {
    ([_x] call RPG_fnc_getCharacterId) isEqualTo _fromCharacterId
};
private _toIndex = allPlayers findIf {
    ([_x] call RPG_fnc_getCharacterId) isEqualTo _toCharacterId
};
if (_fromIndex < 0 || {_toIndex < 0}) exitWith {
    [false, "Both characters must be connected to transfer money."]
};

private _fromUnit = allPlayers select _fromIndex;
private _toUnit = allPlayers select _toIndex;
if ((_fromUnit distance _toUnit) > 5) exitWith {
    [false, "Players must be within 5 metres to transfer money."]
};

private _fromRecord = RPG_characterStates getOrDefault [_fromCharacterId, [0, 1, 0, 0, [], [], []]];
private _toRecord = RPG_characterStates getOrDefault [_toCharacterId, [0, 1, 0, 0, [], [], []]];
if ((_fromRecord select 3) < _amount) exitWith {
    [false, "Insufficient funds."]
};

_fromRecord set [3, (_fromRecord select 3) - _amount];
_toRecord set [3, (_toRecord select 3) + _amount];
RPG_characterStates set [_fromCharacterId, _fromRecord];
RPG_characterStates set [_toCharacterId, _toRecord];
RPG_transactionIds set [_transactionId, true];

[_fromCharacterId] call RPG_fnc_markCampaignDirty;
[_toCharacterId] call RPG_fnc_publishState;
[true, "Transfer complete."]
