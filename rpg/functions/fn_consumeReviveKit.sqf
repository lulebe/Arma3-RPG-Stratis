params [
    ["_reviver", objNull, [objNull]],
    ["_target", objNull, [objNull]]
];

if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
if (isNull _reviver || {isNull _target} || {_reviver isNotEqualTo player}) exitWith {};
if !(_target getVariable ["RPG_reviveInProgress", false]) exitWith {};

private _kitCount = { _x isEqualTo "FirstAidKit" } count (items _reviver);
if (_kitCount > 0) then {
    _reviver removeItem "FirstAidKit";
};

if (isServer) then {
    [_reviver, _target] call RPG_fnc_confirmReviveKit;
} else {
    [_reviver, _target] remoteExecCall ["RPG_fnc_confirmReviveKit", 2];
};
