// Client: tells a player that another player sent them money.
params [["_senderName", ""], ["_amount", 0]];

if (!hasInterface) exitWith {};
[
    "MONEY RECEIVED",
    format ["%1 sent you %2 CR.", _senderName, _amount toFixed 0],
    "rpg\ui\images\page_money_ca.paa",
    [0.98, 0.78, 0.38, 1],
    "Default"
] call RPG_fnc_showNotice;
