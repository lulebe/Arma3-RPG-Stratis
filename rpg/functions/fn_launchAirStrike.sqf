// Server, scheduled: a jet flies over the target, and a charge explodes there when it passes. The jet
// is only for show: it has no ammunition, nobody shoots at it, and it is moved along a straight line.
//   _target : position ASL.
//   _rank   : Air Strike rank of the player, picks the charge from RPG_airStrikeCharges.
//   _player : who called it. Kills by the blast count as theirs.
params [["_target", [0, 0, 0]], ["_rank", 1], ["_player", objNull]];

if (!isServer) exitWith {};

// It comes from behind the player, so it appears out of their sight and passes over their head.
private _heading = _player getDir _target;
private _direction = [sin _heading, cos _heading, 0];
private _velocity = _direction vectorMultiply RPG_airStrikeJetSpeed;
private _duration = RPG_airStrikeDelaySeconds + RPG_airStrikeJetExitSeconds;
private _start = _target vectorDiff (_velocity vectorMultiply RPG_airStrikeDelaySeconds);
private _end = _start vectorAdd (_velocity vectorMultiply _duration);

// High enough for the highest hill on the way.
private _altitude = 0;
for "_seconds" from 0 to _duration step 0.25 do {
    _altitude = _altitude max (getTerrainHeightASL (_start vectorAdd (_velocity vectorMultiply _seconds)));
};
_altitude = _altitude + RPG_airStrikeJetHeight;
_start set [2, _altitude];
_end set [2, _altitude];

private _jet = createVehicle [RPG_airStrikeJetClass, ASLToAGL _start, [], 0, "FLY"];
_jet allowDamage false;
_jet setVehicleAmmo 0;
private _group = createVehicleCrew _jet;
_group deleteGroupWhenEmpty true;
_group setBehaviour "CARELESS";
_group setCombatMode "BLUE"; // never fire
{
    private _unit = _x;
    _unit setCaptive true;
    _unit allowDamage false;
    {_unit disableAI _x} forEach ["MOVE", "TARGET", "AUTOTARGET"];
} forEach (crew _jet);

private _startedAt = time;
private _hasExploded = false;
waitUntil {
    private _elapsed = time - _startedAt;
    _jet setVelocityTransformation [
        _start, _end, _velocity, _velocity, _direction, _direction, [0, 0, 1], [0, 0, 1],
        (_elapsed / _duration) min 1
    ];
    if (!_hasExploded && {_elapsed >= RPG_airStrikeDelaySeconds}) then {
        _hasExploded = true;
        private _charge = createVehicle [RPG_airStrikeCharges select (_rank - 1), ASLToAGL _target, [], 0, "CAN_COLLIDE"];
        _charge setPosASL _target;
        _charge setShotParents [vehicle _player, _player];
        triggerAmmo _charge;
    };
    _elapsed >= _duration
};

{_jet deleteVehicleCrew _x} forEach (crew _jet);
deleteVehicle _jet;
