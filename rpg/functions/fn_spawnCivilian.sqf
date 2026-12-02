// Server: creates a lightweight civilian agent. Returns the agent or objNull.
// _offersQuest: marks the civilian as a quest source (floating sphere). Quest
// content comes from the future random-quest generator, never authored quests.
params [
    ["_position", [0, 0, 0], [[]]],
    ["_direction", 0, [0]],
    ["_wander", false, [false]],
    ["_offersQuest", false, [false]],
    ["_class", "", [""]]
];

if (!isServer) exitWith { objNull };

private _classes = RPG_civilianClasses select {
    isClass (configFile >> "CfgVehicles" >> _x)
};
if (isClass (configFile >> "CfgVehicles" >> _class)) then {
    _classes = [_class];
};
if (_classes isEqualTo []) exitWith { objNull };

// Agents have no group and far less AI overhead than normal units.
private _civilian = createAgent [selectRandom _classes, _position, [], 0, "CAN_COLLIDE"];
_civilian setDir _direction;
_civilian setBehaviour "CARELESS";
_civilian setSpeedMode "LIMITED";
_civilian forceWalk true;
{ _civilian disableAI _x } forEach [
    "TARGET", "AUTOTARGET", "AUTOCOMBAT", "SUPPRESSION", "COVER",
    "CHECKVISIBLE", "FSM", "AIMINGERROR", "WEAPONAIM"
];
removeAllWeapons _civilian;
_civilian allowFleeing 0;

_civilian setVariable ["RPG_ambientCivilian", true];
_civilian setVariable ["RPG_civilianWander", _wander];
_civilian setVariable ["RPG_civilianNextMove", time + random 10];
_civilian setVariable ["RPG_civilianHome", _position];

if (_offersQuest) then {
    _civilian setVariable ["RPG_civilianOffersQuest", true, true];
    [_civilian] call RPG_fnc_registerCivilianQuestGiver;
};

_civilian
