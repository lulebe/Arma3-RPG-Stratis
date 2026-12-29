// Client: opens the window that asks whether to buy a home.
params [["_homeId", ""], ["_name", ""], ["_price", 0]];

if (!hasInterface || {_homeId isEqualTo ""}) exitWith {};
uiNamespace setVariable ["RPG_homePurchaseId", _homeId];
closeDialog 0;
createDialog "RPG_HomePurchase";
private _display = findDisplay 9700;
if (isNull _display) exitWith {};

private _money = [RPG_clientCharacterState, "money", 0] call RPG_fnc_characterRecordGet;
private _canPay = _money >= _price;
(_display displayCtrl 9701) ctrlSetText _name;
// A home without its own photo keeps the picture set in the dialog.
private _photo = format ["rpg\ui\images\homes\%1_co.paa", _homeId];
if (fileExists _photo) then {(_display displayCtrl 9707) ctrlSetText _photo};
(_display displayCtrl 9702) ctrlSetText format ["%1 CR", _price toFixed 0];
private _moneyLine = text (if (_canPay) then {
    format ["You have %1 CR.", _money toFixed 0]
} else {
    format ["You have %1 CR. You need %2 CR more.", _money toFixed 0, (_price - _money) toFixed 0]
});
_moneyLine setAttributes ["color", ["#EB6B57", "#85D680"] select _canPay];
(_display displayCtrl 9703) ctrlSetStructuredText composeText [
    text "For all players: terminals, beds and fast travel.", lineBreak, _moneyLine
];
(_display displayCtrl 9704) ctrlEnable _canPay;
