params [
    ["_reviver", objNull, [objNull]],
    ["_target", objNull, [objNull]]
];

if (!isServer) exitWith {};
if (
    isNull _reviver ||
    {isNull _target} ||
    {!isPlayer _reviver} ||
    {!isPlayer _target} ||
    {!alive _reviver} ||
    {!alive _target} ||
    {!(_target getVariable ["RPG_isDowned", false])} ||
    {_target getVariable ["RPG_reviveInProgress", false]} ||
    {_reviver distance _target > RPG_reviveDistance}
) exitWith {};
if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo owner _reviver}) exitWith {};

private _isSelfRevive = _reviver isEqualTo _target;
private _invalidRevive = false;
if (_isSelfRevive) then {
    private _nearbyReviver = allPlayers findIf {
        _x isNotEqualTo _target &&
        {alive _x} &&
        {!(_x getVariable ["RPG_isDowned", false])} &&
        {_x distance _target <= RPG_reviveDistance}
    };
    _invalidRevive = _nearbyReviver >= 0;
} else {
    _invalidRevive = _reviver getVariable ["RPG_isDowned", false];
};
if (_invalidRevive) exitWith {};

private _kitCount = { _x isEqualTo "FirstAidKit" } count (items _reviver);
if (_kitCount < 1) exitWith {};

_target setVariable ["RPG_reviveInProgress", true, true];
_target setVariable ["RPG_reviveCaller", _reviver];
_target setVariable ["RPG_reviveKitCountBefore", _kitCount];

if ((owner _reviver) isEqualTo 2 && {hasInterface}) then {
    [_reviver, _target] call RPG_fnc_consumeReviveKit;
} else {
    [_reviver, _target] remoteExecCall ["RPG_fnc_consumeReviveKit", owner _reviver];
};
