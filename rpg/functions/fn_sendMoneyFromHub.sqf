// Client: asks the server to send the entered amount to the player selected on the Hub's Money page.
if (!hasInterface) exitWith {};
private _display = uiNamespace getVariable ["RPG_display", displayNull];
if (isNull _display) exitWith {};

private _list = _display displayCtrl 8740;
private _amountField = _display displayCtrl 8741;
private _toCharacterId = _list lbData (lbCurSel _list);
private _amountText = trim (ctrlText _amountField);

if (_toCharacterId isEqualTo "") exitWith {
    [false, "Pick a player first."] call RPG_fnc_moneyTransferResult;
};
if !(_amountText regexMatch "[0-9]+") exitWith {
    [false, "Enter a whole number."] call RPG_fnc_moneyTransferResult;
};
private _amount = parseNumber _amountText;
if (_amount < 1) exitWith {
    [false, "Enter at least 1 CR."] call RPG_fnc_moneyTransferResult;
};
if (([RPG_clientCharacterState, "money", 0] call RPG_fnc_characterRecordGet) < _amount) exitWith {
    [false, "Not enough money."] call RPG_fnc_moneyTransferResult;
};

// Emptied right away, so that a second click cannot send the same amount again.
_amountField ctrlSetText "";
(_display displayCtrl 8743) ctrlSetStructuredText (text "Sending...");

if (isServer) then {
    [_toCharacterId, _amount] call RPG_fnc_requestMoneyTransfer;
} else {
    [_toCharacterId, _amount] remoteExecCall ["RPG_fnc_requestMoneyTransfer", 2];
};
