// Server: moves money from one connected character to another. Returns [success, message].
params [["_fromCharacterId", ""], ["_toCharacterId", ""], ["_amount", 0]];

if (!isServer) exitWith {[false, "Money transfers can only be processed by the server."]};
if (_fromCharacterId isEqualTo "" || {_toCharacterId isEqualTo ""} ||
    {_fromCharacterId isEqualTo _toCharacterId}) exitWith {
    [false, "A sender and a different recipient are required."]
};
if (!(_amount isEqualType 0) || {!finite _amount} || {_amount < 1} || {(floor _amount) isNotEqualTo _amount}) exitWith {
    [false, "The amount must be a whole number of at least 1."]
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

private _fromRecord = RPG_characterStates getOrDefault [_fromCharacterId, [] call RPG_fnc_characterRecordNew];
private _toRecord = RPG_characterStates getOrDefault [_toCharacterId, [] call RPG_fnc_characterRecordNew];
if (([_fromRecord, "money", 0] call RPG_fnc_characterRecordGet) < _amount) exitWith {
    [false, "Not enough money."]
};

[_fromRecord, "money", ([_fromRecord, "money", 0] call RPG_fnc_characterRecordGet) - _amount] call RPG_fnc_characterRecordSet;
[_toRecord, "money", ([_toRecord, "money", 0] call RPG_fnc_characterRecordGet) + _amount] call RPG_fnc_characterRecordSet;
RPG_characterStates set [_fromCharacterId, _fromRecord];
RPG_characterStates set [_toCharacterId, _toRecord];

[_fromCharacterId] call RPG_fnc_markCampaignDirty;
[_toCharacterId] call RPG_fnc_publishState;
[true, "Transfer complete."]
