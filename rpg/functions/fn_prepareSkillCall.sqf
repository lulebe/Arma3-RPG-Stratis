// Client: runs when the key of a skill is pressed. Checks training and cooldown, and finds the spot the
// player looks at. Returns it as position ASL, or [] if the skill cannot be used; the player is told why.
//   _skillId : skill whose key was pressed. RPG_skillReadyAt holds the time each skill is ready again.
//   _range   : farthest spot in metres, at most 5000.
params [["_skillId", ""], ["_range", 0]];

if (!hasInterface || {!(missionNamespace getVariable ["RPG_clientStateReceived", false])}) exitWith {[]};
private _frameVariable = format ["RPG_%1KeyFrame", _skillId];
if ((missionNamespace getVariable [_frameVariable, -1]) isEqualTo diag_frameNo) exitWith {[]};
missionNamespace setVariable [_frameVariable, diag_frameNo];

if (
    dialog || {visibleMap} || {!alive player} ||
    {player getVariable ["RPG_isDowned", false]} || {player getVariable ["RPG_localDowned", false]}
) exitWith {[]};

private _icon = RPG_skillIcons get _skillId;
private _name = RPG_skillNames get _skillId;
if (([_skillId] call RPG_fnc_getSkillRank) < 1) exitWith {
    [
        "TRAINING NEEDED",
        format ["This requires %1 training.", _name],
        "rpg\ui\images\lock_ca.paa",
        [0.92, 0.42, 0.34, 1]
    ] call RPG_fnc_showNotice;
    []
};

private _wait = (RPG_skillReadyAt getOrDefault [_skillId, 0]) - time;
if (_wait > 0) exitWith {
    [format ["%1 NOT READY", toUpper _name], format ["Ready again in %1 seconds.", ceil _wait], _icon, [0.92, 0.42, 0.34, 1]] call RPG_fnc_showNotice;
    []
};

// "FIRE" is what stops bullets, so leaves in front of the player do not count as the target.
private _eye = AGLToASL (positionCameraToWorld [0, 0, 0]);
private _hits = lineIntersectsSurfaces [
    _eye, AGLToASL (positionCameraToWorld [0, 0, _range]),
    cameraOn, player, true, 1, "FIRE", "NONE"
];
if (_hits isEqualTo []) exitWith {
    ["NO TARGET", format ["Look at a spot within %1 m.", _range], _icon, [0.92, 0.42, 0.34, 1]] call RPG_fnc_showNotice;
    []
};
private _target = (_hits select 0) select 0;
// The line goes through water to the sea floor: take the point on the surface.
private _eyeHeight = _eye select 2;
private _targetHeight = _target select 2;
if (_targetHeight < 0 && {_eyeHeight > 0}) then {
    _target = _eye vectorAdd ((_target vectorDiff _eye) vectorMultiply (_eyeHeight / (_eyeHeight - _targetHeight)));
};
_target
