// Server, scheduled: takes the money and lets a crate or a vehicle come down on a parachute.
//   _className : RPG_supplyDropCrateClass or a vehicle class.
//   _position  : free spot on the ground, position ATL.
//   _player    : who called it. The crate is filled for their weapons and their Supply Drop rank.
params [["_className", ""], ["_position", [0, 0, 0]], ["_player", objNull]];

if (!isServer || {isNull _player}) exitWith {};

private _characterId = [_player] call RPG_fnc_getCharacterId;
private _isCrate = _className isEqualTo RPG_supplyDropCrateClass;
private _price = [RPG_supplyDropVehiclePrice, RPG_supplyDropCratePrice] select _isCrate;
private _character = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
if (([_character, "money", 0] call RPG_fnc_characterRecordGet) < _price) exitWith {};
[_characterId, -_price] call RPG_fnc_adjustMoney;

private _start = _position vectorAdd [0, 0, RPG_supplyDropHeight];
private _cargo = objNull;
if (_isCrate) then {
    _cargo = createVehicle [_className, _start, [], 0, "CAN_COLLIDE"];
    [_cargo, _player, ["supplyDrop", _characterId] call RPG_fnc_getSkillRank] call RPG_fnc_fillSupplyCrate;
} else {
    _cargo = [_className, _start] call RPG_fnc_createUnlockedVehicle;
};
_cargo allowDamage false;

private _parachute = createVehicle ["B_Parachute_02_F", _start, [], 0, "FLY"];
_parachute setPosATL _start;
_cargo attachTo [_parachute, [0, 0, 0]];

// Steered, so that the wind does not carry it away. The time limit is for a parachute that gets stuck.
private _deadline = time + 2 * RPG_supplyDropHeight / RPG_supplyDropSpeed;
waitUntil {
    private _offset = _position vectorDiff (getPosATL _parachute);
    _parachute setVelocity [_offset select 0, _offset select 1, -RPG_supplyDropSpeed];
    isNull _parachute || {(getPosATL _cargo select 2) < 1} || {time > _deadline}
};
detach _cargo;
deleteVehicle _parachute;
_cargo setPosATL _position;
_cargo setVectorUp (surfaceNormal _position);
_cargo setVelocity [0, 0, 0];
sleep 2;
_cargo allowDamage true;

if (!_isCrate) exitWith {};
sleep RPG_supplyDropCrateSeconds;
waitUntil {
    sleep 10;
    allPlayers findIf {_x distance _cargo < RPG_supplyDropCrateKeepDistance} < 0
};
deleteVehicle _cargo;
