params [
    ["_characterId", "", [""]],
    ["_amount", 0, [0]],
    ["_transactionId", "", [""]]
];

if (!isServer) exitWith {[false, "Money can only be changed by the server."]};
if (_characterId isEqualTo "" || {_transactionId isEqualTo ""} || {_amount isEqualTo 0}) exitWith {
    [false, "A character, non-zero amount, and transaction id are required."]
};
if !((floor _amount) isEqualTo _amount) exitWith {
    [false, "Money amounts must be whole numbers."]
};
if !(isNil {RPG_transactionIds get _transactionId}) exitWith {
    [false, "This money transaction was already applied."]
};

private _record = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
private _newBalance = ([_record, "money", 0] call RPG_fnc_characterRecordGet) + _amount;
if (_newBalance < 0) exitWith {
    [false, "Insufficient funds."]
};

[_record, "money", _newBalance] call RPG_fnc_characterRecordSet;
RPG_characterStates set [_characterId, _record];
RPG_transactionIds set [_transactionId, true];

diag_log format ["[RPG] Money for '%1' changed by %2; balance is %3.", _characterId, _amount, _newBalance];
[_characterId] call RPG_fnc_markCampaignDirty;
[true, _newBalance]
