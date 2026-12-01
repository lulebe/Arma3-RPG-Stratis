params [["_characterId", "", [""]]];

if (!isServer) exitWith {};

private _snapshot = [_characterId] call RPG_fnc_makeStateSnapshot;
if (_characterId isEqualTo "") then {
    if (hasInterface) then {
        [_snapshot] call RPG_fnc_receiveStateSnapshot;
    };
    [_snapshot] remoteExecCall ["RPG_fnc_receiveStateSnapshot", -2];
} else {
    private _playerIndex = allPlayers findIf {
        (_x getVariable ["RPG_characterId", vehicleVarName _x]) isEqualTo _characterId
    };
    if (_playerIndex < 0) exitWith {};

    private _unit = allPlayers select _playerIndex;
    private _targetOwner = owner _unit;
    if (_targetOwner isEqualTo 2 && {hasInterface}) then {
        [_snapshot] call RPG_fnc_receiveStateSnapshot;
    } else {
        [_snapshot] remoteExecCall ["RPG_fnc_receiveStateSnapshot", _targetOwner];
    };
};
