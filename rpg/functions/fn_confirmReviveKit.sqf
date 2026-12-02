params [
    ["_reviver", objNull, [objNull]],
    ["_target", objNull, [objNull]]
];

if (!isServer || {isNull _reviver} || {isNull _target}) exitWith {};
if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo owner _reviver}) exitWith {};
if (
    !(_target getVariable ["RPG_reviveInProgress", false]) ||
    {_target getVariable ["RPG_reviveCaller", objNull] isNotEqualTo _reviver}
) exitWith {};

private _kitCountBefore = _target getVariable ["RPG_reviveKitCountBefore", 0];
[_reviver, _target, _kitCountBefore] spawn {
    params ["_reviver", "_target", "_kitCountBefore"];
    private _isSelfRevive = _reviver isEqualTo _target;
    private _waitUntil = diag_tickTime + 3;
    waitUntil {
        sleep 0.1;
        isNull _reviver ||
        {!alive _reviver} ||
        {_reviver distance _target > RPG_reviveDistance} ||
        {{_x isEqualTo "FirstAidKit"} count (items _reviver) < _kitCountBefore} ||
        {diag_tickTime >= _waitUntil}
    };

    private _kitConsumed = !isNull _reviver &&
        {{_x isEqualTo "FirstAidKit"} count (items _reviver) < _kitCountBefore};
    if (
        !_kitConsumed ||
        {!alive _reviver} ||
        {!alive _target} ||
        {!(_target getVariable ["RPG_isDowned", false])} ||
        {_reviver distance _target > RPG_reviveDistance}
    ) exitWith {
        if (!isNull _target) then {
            _target setVariable ["RPG_reviveInProgress", false, true];
            _target setVariable ["RPG_reviveCaller", objNull];
            _target setVariable ["RPG_reviveKitCountBefore", -1];
        };
    };

    private _characterId = [_reviver] call RPG_fnc_getCharacterId;
    private _character = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
    private _skills = [_character, "skills", []] call RPG_fnc_characterRecordGet;
    private _medicalIndex = _skills findIf {(_x select 0) isEqualTo "medical"};
    private _medicalRank = if (_medicalIndex < 0) then {0} else {(_skills select _medicalIndex) select 1};
    private _reviveDuration = (RPG_reviveBaseSeconds * (0.5 ^ _medicalRank)) max RPG_reviveMinimumSeconds;
    private _reviveEndsAt = diag_tickTime + _reviveDuration;

    waitUntil {
        sleep 0.25;
        !alive _reviver ||
        {!alive _target} ||
        {!(_target getVariable ["RPG_isDowned", false])} ||
        {!_isSelfRevive && {_reviver getVariable ["RPG_isDowned", false]}} ||
        {_reviver distance _target > RPG_reviveDistance} ||
        {diag_tickTime >= _reviveEndsAt}
    };

    if (
        alive _reviver &&
        {alive _target} &&
        {_target getVariable ["RPG_isDowned", false]} &&
        {_isSelfRevive || {!(_reviver getVariable ["RPG_isDowned", false])}} &&
        {_reviver distance _target <= RPG_reviveDistance}
    ) then {
        _target setVariable ["RPG_isDowned", false, true];
        _target setVariable ["RPG_reviveInProgress", false, true];
        _target setVariable ["RPG_downedUntil", -1, true];
        private _targetOwner = owner _target;
        if (_targetOwner isEqualTo 2 && {hasInterface}) then {
            [_target, "revived"] call RPG_fnc_applyMedicalState;
        } else {
            [_target, "revived"] remoteExecCall ["RPG_fnc_applyMedicalState", _targetOwner];
        };
        diag_log format [
            "[RPG] %1 revived %2 in %3 seconds (medical rank %4).",
            _reviver,
            _target,
            _reviveDuration,
            _medicalRank
        ];
    } else {
        _target setVariable ["RPG_reviveInProgress", false, true];
    };

    _target setVariable ["RPG_reviveCaller", objNull];
    _target setVariable ["RPG_reviveKitCountBefore", -1];
};
