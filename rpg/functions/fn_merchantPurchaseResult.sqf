// Client: receives a merchant purchase result.
params [["_success", false], ["_message", ""]];

private _display = findDisplay 9480;
if (isNull _display) exitWith {
    ["MERCHANT", _message, "rpg\ui\images\shop_ca.paa"] call RPG_fnc_showNotice;
};
private _line = text _message;
_line setAttributes ["color", ["#EB6B57", "#85D680"] select _success];
(_display displayCtrl 9480) ctrlSetStructuredText composeText [_line];
[] call RPG_fnc_refreshMerchantMenu;
