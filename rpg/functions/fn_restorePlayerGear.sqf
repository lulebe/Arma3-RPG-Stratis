// Client: puts the last recorded gear on the player's unit and records the gear of that unit from now on.
params [["_unit", objNull]];

if (RPG_playerGear isNotEqualTo []) then {
    _unit setUnitLoadout RPG_playerGear;
};
RPG_gearUnit = _unit;
