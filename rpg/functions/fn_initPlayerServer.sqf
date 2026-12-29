params [["_unit", objNull], ["_didJIP", false]];

if (!isServer || {isNull _unit}) exitWith {};
// Not before the save is loaded, or the player would get an empty character.
waitUntil {!isNil "RPG_questStatesLoaded"};

private _characterId = [_unit] call RPG_fnc_getCharacterId;
if (_characterId isEqualTo "") then {
    diag_log format [
        "[RPG] Player unit %1 has no stable RPG_characterId or Eden variable name. Character progression will not persist.",
        _unit
    ];
    private _snapshot = [""] call RPG_fnc_makeStateSnapshot;
    private _ownerId = owner _unit;
    if (_ownerId isEqualTo 2 && {hasInterface}) then {
        [_snapshot] call RPG_fnc_receiveStateSnapshot;
    } else {
        [_snapshot] remoteExecCall ["RPG_fnc_receiveStateSnapshot", _ownerId];
    };
} else {
    _unit setVariable ["RPG_characterId", _characterId, true];
    if (isNil {RPG_characterStates get _characterId}) then {
        RPG_characterStates set [_characterId, [] call RPG_fnc_characterRecordNew];
        [_characterId] call RPG_fnc_markCampaignDirty;
    };

    diag_log format [
        "[RPG] Syncing character '%1' for owner %2 (JIP: %3).",
        _characterId,
        owner _unit,
        _didJIP
    ];
    [_characterId] call RPG_fnc_publishState;
};
