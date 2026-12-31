// Client, scheduled: removes the player from a vehicle seat their skills do not permit.
//   [_unit, _vehicle, _switchedSeat] spawn RPG_fnc_enforceSeatAccess
// After a seat switch the player goes back to a passenger seat, so nobody is thrown out mid-flight.
params [["_unit", objNull], ["_vehicle", objNull], ["_switchedSeat", false]];

if (isNull _vehicle || {_vehicle isKindOf "ParachuteBase"}) exitWith {};

private _syncDeadline = diag_tickTime + 10;
waitUntil {
    sleep 0.1;
    (missionNamespace getVariable ["RPG_clientStateReceived", false]) ||
    {diag_tickTime >= _syncDeadline} ||
    {!alive _unit} ||
    {vehicle _unit isNotEqualTo _vehicle}
};
if (!alive _unit || {vehicle _unit isNotEqualTo _vehicle}) exitWith {};

// Read the seat now, because it can differ from the one the event reported.
private _crew = fullCrew _vehicle;
private _seatIndex = _crew findIf {(_x select 0) isEqualTo _unit};
if (_seatIndex < 0) exitWith {};
(_crew select _seatIndex) params ["", "_role", "", "", "_personTurret"];

// Passenger seats that can fire personal weapons are person turrets, not gunner seats.
private _requiredRank = switch (toLower _role) do {
    case "driver": {[1, 0] select (_vehicle isKindOf "Ship")}; // Anyone can drive a boat.
    case "gunner";
    case "commander";
    case "turret": {[2, 0] select _personTurret};
    default {0};
};
if (_requiredRank isEqualTo 0) exitWith {};

private _requiredSkill = if (_vehicle isKindOf "Air") then {"piloting"} else {"driving"};
if (_vehicle isKindOf "StaticWeapon") then {
    // Static machine guns and grenade machine guns count as machine guns, everything else as launchers.
    private _isMachineGun = _vehicle isKindOf "StaticMGWeapon" || {(toLower typeOf _vehicle) find "gmg" >= 0};
    _requiredSkill = ["explosives", "weapons"] select _isMachineGun;
    _requiredRank = [3, 2] select _isMachineGun;
};
private _message = "";
if !(missionNamespace getVariable ["RPG_clientStateReceived", false]) then {
    _message = "Vehicle access is unavailable until character data is synchronized.";
} else {
    if (([_requiredSkill] call RPG_fnc_getSkillRank) < _requiredRank) then {
        _message = format [
            "That seat requires %1 rank %2.",
            RPG_skillNames getOrDefault [_requiredSkill, _requiredSkill],
            _requiredRank
        ];
    };
};
if (_message isEqualTo "") exitWith {};

moveOut _unit;
if (_switchedSeat) then {
    _unit moveInCargo _vehicle;
};
["TRAINING NEEDED", _message, "rpg\ui\images\lock_ca.paa", [0.92, 0.42, 0.34, 1]] call RPG_fnc_showNotice;
