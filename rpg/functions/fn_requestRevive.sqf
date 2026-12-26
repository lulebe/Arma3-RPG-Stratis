params [["_reviver", objNull], ["_target", objNull]];

if (isNull _reviver || {isNull _target}) exitWith {};
if (!isPlayer _reviver || {!isPlayer _target}) exitWith {};
if (!alive _reviver || {!alive _target}) exitWith {};
if (!(_target getVariable ["RPG_isDowned", false])) exitWith {};
if (_reviver distance _target > RPG_reviveDistance) exitWith {};

if ({_x isEqualTo "FirstAidKit"} count (items _reviver) < 1) exitWith {};

if (isServer) then {
    [_reviver, "FirstAidKit"] remoteExecCall ["removeItem", _reviver];
    _target setVariable ["RPG_isDowned", false, true];
    _target setVariable ["RPG_downedUntil", -1, true];
    _target setVariable ["RPG_downedDuration", 0, true];
    private _targetOwner = owner _target;
    if (_targetOwner isEqualTo 2 && {hasInterface}) then {
        [_target, "revived"] call RPG_fnc_applyMedicalState;
    } else {
        [_target, "revived"] remoteExecCall ["RPG_fnc_applyMedicalState", _targetOwner];
    };
} else {
    [_reviver, _target] remoteExecCall ["RPG_fnc_requestRevive", 2];
};
