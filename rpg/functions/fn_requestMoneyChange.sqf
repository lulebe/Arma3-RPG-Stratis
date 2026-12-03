params [["_amount", 0]];
if (!isServer) exitWith {};

private _requestOwner = remoteExecutedOwner;
if (_requestOwner <= 0 || {_amount isEqualTo 0}) exitWith {};

private _playerIndex = allPlayers findIf {owner _x isEqualTo _requestOwner};
if (_playerIndex < 0) exitWith {};
private _characterId = (allPlayers select _playerIndex) getVariable ["RPG_characterId", ""];
if (_characterId isNotEqualTo "") then {
    private _record = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
    private _balance = ([_record, "money", 0] call RPG_fnc_characterRecordGet) + _amount;
    if (_balance >= 0) then {
        [_record, "money", _balance] call RPG_fnc_characterRecordSet;
        RPG_characterStates set [_characterId, _record];
        [_characterId] call RPG_fnc_markCampaignDirty;
    };
};
