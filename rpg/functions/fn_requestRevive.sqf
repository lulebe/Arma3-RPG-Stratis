// Server: revives a downed player after a finished hold action (RPG_fnc_refreshReviveHoldActions), which
// has already checked the distance and the reviver.
params ["_reviver", "_target"];

// The target can bleed out, or be revived by somebody else, while the request is on its way.
if (!isServer || {!alive _target} || {!(_target getVariable ["RPG_isDowned", false])}) exitWith {};

_target setVariable ["RPG_isDowned", false, true];
_target setVariable ["RPG_downedUntil", -1, true];
_target setVariable ["RPG_downedDuration", 0, true];
diag_log format ["[RPG] Player %1 was revived by %2.", _target, _reviver];
if (local _target) then {
    [_target, "revived"] call RPG_fnc_applyMedicalState;
} else {
    [_target, "revived"] remoteExecCall ["RPG_fnc_applyMedicalState", _target];
};
