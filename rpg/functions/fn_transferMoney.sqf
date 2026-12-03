params [["_fromCharacterId", ""], ["_toCharacterId", ""], ["_amount", 0]];

if (!isServer) exitWith {[false, "Money transfers can only be processed by the server."]};
if (_fromCharacterId isEqualTo "" || {_toCharacterId isEqualTo ""} ||
    {_fromCharacterId isEqualTo _toCharacterId} || {_amount <= 0}) exitWith {
    [false, "A valid sender, recipient and positive amount are required."]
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

private _fromRecord = RPG_characterStates getOrDefault [_fromCharacterId, [] call RPG_fnc_characterRecordNew];
private _toRecord = RPG_characterStates getOrDefault [_toCharacterId, [] call RPG_fnc_characterRecordNew];
if (([_fromRecord, "money", 0] call RPG_fnc_characterRecordGet) < _amount) exitWith {
    [false, "Insufficient funds."]
};

[_fromRecord, "money", ([_fromRecord, "money", 0] call RPG_fnc_characterRecordGet) - _amount] call RPG_fnc_characterRecordSet;
[_toRecord, "money", ([_toRecord, "money", 0] call RPG_fnc_characterRecordGet) + _amount] call RPG_fnc_characterRecordSet;
RPG_characterStates set [_fromCharacterId, _fromRecord];
RPG_characterStates set [_toCharacterId, _toRecord];

[_fromCharacterId] call RPG_fnc_markCampaignDirty;
[_toCharacterId] call RPG_fnc_publishState;
[true, "Transfer complete."]
