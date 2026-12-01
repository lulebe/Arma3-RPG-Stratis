params [["_unit", objNull, [objNull]]];

if (!isServer || {isNull _unit} || {!isPlayer _unit} || {!alive _unit}) exitWith {};
if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo owner _unit}) exitWith {
    diag_log "[RPG] Rejected a downed-state request from a non-owning client.";
};
if (_unit getVariable ["RPG_isDowned", false]) exitWith {};

_unit setVariable ["RPG_isDowned", true, true];
_unit setVariable ["RPG_reviveInProgress", false, true];
private _expiresAt = serverTime + RPG_downedDurationSeconds;
_unit setVariable ["RPG_downedUntil", _expiresAt, true];
diag_log format ["[RPG] Player %1 is downed; bleedout in %2 seconds.", _unit, RPG_downedDurationSeconds];

private _ownerId = owner _unit;
if (_ownerId isEqualTo 2 && {hasInterface}) then {
    [_unit, "downed"] call RPG_fnc_applyMedicalState;
} else {
    [_unit, "downed"] remoteExecCall ["RPG_fnc_applyMedicalState", _ownerId];
};

[_unit, _expiresAt] spawn {
    params ["_unit", "_expiresAt"];
    waitUntil {
        sleep 1;
        !alive _unit ||
        {!(_unit getVariable ["RPG_isDowned", false])} ||
        {serverTime >= _expiresAt}
    };

    if (alive _unit && {_unit getVariable ["RPG_isDowned", false]}) then {
        _unit setVariable ["RPG_isDowned", false, true];
        _unit setVariable ["RPG_reviveInProgress", false, true];
        diag_log format ["[RPG] Player %1 bled out.", _unit];
        private _unitOwner = owner _unit;
        if (_unitOwner isEqualTo 2 && {hasInterface}) then {
            [_unit, "bleedout"] call RPG_fnc_applyMedicalState;
        } else {
            [_unit, "bleedout"] remoteExecCall ["RPG_fnc_applyMedicalState", _unitOwner];
        };
    };
};
