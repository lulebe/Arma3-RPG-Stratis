// Server: remembers that a player hit, killed or nearly hit a soldier. Called by the event handlers
// from RPG_fnc_updateHunting, which starts the hunt on its next pass.
params [["_unit", objNull], ["_source", objNull], ["_instigator", objNull]];

// Without an instigator the source can be the vehicle that ran the soldier over.
private _attacker = [_instigator, _source] select (isNull _instigator);
private _player = if (isPlayer _attacker) then {
    _attacker
} else {
    ((crew _attacker) select {isPlayer _x}) param [0, objNull]
};
if (!isNull _player) then {(group _unit) setVariable ["RPG_huntAttacker", _player]};
