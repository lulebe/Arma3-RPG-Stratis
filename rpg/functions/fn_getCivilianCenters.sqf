// Server: one position per living player around which ambient civilians are kept. For a moving
// player it lies ahead, so a town fills before they arrive and what is behind is removed sooner.
(allPlayers select {alive _x}) apply {
    private _velocity = velocity vehicle _x;
    private _speed = vectorMagnitude [_velocity select 0, _velocity select 1, 0];
    private _ahead = (_speed * RPG_civilianLookAheadSeconds) min RPG_civilianLookAheadMaxDistance;
    if (_speed < 3) then {
        getPosATL _x
    } else {
        _x getPos [_ahead, (_velocity select 0) atan2 (_velocity select 1)]
    }
}
