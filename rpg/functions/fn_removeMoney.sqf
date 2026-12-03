params [["_characterId", ""], ["_amount", 0]];
if (isServer) exitWith {
    [_characterId, -_amount] call RPG_fnc_adjustMoney
};

[-_amount] remoteExecCall ["RPG_fnc_requestMoneyChange", 2]

