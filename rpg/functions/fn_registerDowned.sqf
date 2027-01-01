params [["_unit", objNull]];

if (!isServer || {isNull _unit} || {!isPlayer _unit} || {!alive _unit}) exitWith {};
if (_unit getVariable ["RPG_isDowned", false]) exitWith {};

_unit setVariable ["RPG_isDowned", true, true];
private _characterId = [_unit] call RPG_fnc_getCharacterId;
private _strengthRank = if (_characterId isEqualTo "") then {0} else {
    private _record = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
    private _skills = [_record, "skills", []] call RPG_fnc_characterRecordGet;
    private _skillIndex = _skills findIf {(_x select 0) isEqualTo "strength"};
    if (_skillIndex < 0) then {0} else {((_skills select _skillIndex) select 1) max 0}
};
private _downedDuration = RPG_downedDurationSeconds + (_strengthRank * RPG_downedDurationIncreasePerStrengthRank);
private _expiresAt = serverTime + _downedDuration;
_unit setVariable ["RPG_downedUntil", _expiresAt, true];
// A savegame restores "time" but not serverTime, so the bleedout itself counts with "time".
private _deadline = time + _downedDuration;
_unit setVariable ["RPG_downedDeadline", _deadline];
_unit setVariable ["RPG_downedDuration", _downedDuration, true];
diag_log format ["[RPG] Player %1 is downed; bleedout in %2 seconds (strength rank %3).", _unit, _downedDuration, _strengthRank];

if (local _unit) then {
    [_unit, "downed"] call RPG_fnc_applyMedicalState;
} else {
    [_unit, "downed"] remoteExecCall ["RPG_fnc_applyMedicalState", _unit];
};

[_unit, _deadline] spawn {
    params ["_unit", "_deadline"];
    // A player can be revived and downed again within a second. The new deadline then ends this timer.
    private _isBleeding = {
        alive _unit &&
        {_unit getVariable ["RPG_isDowned", false]} &&
        {(_unit getVariable "RPG_downedDeadline") isEqualTo _deadline}
    };
    waitUntil {
        sleep 1;
        !(call _isBleeding) || {time >= _deadline}
    };

    if (call _isBleeding) then {
        _unit setVariable ["RPG_isDowned", false, true];
        _unit setVariable ["RPG_downedDuration", 0, true];
        diag_log format ["[RPG] Player %1 bled out.", _unit];
        if (local _unit) then {
            [_unit, "bleedout"] call RPG_fnc_applyMedicalState;
        } else {
            [_unit, "bleedout"] remoteExecCall ["RPG_fnc_applyMedicalState", _unit];
        };
    };
};
