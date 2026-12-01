params [["_unit", objNull, [objNull]]];

if (isNull _unit) exitWith {""};

private _characterId = _unit getVariable ["RPG_characterId", ""];
if (_characterId isEqualTo "") then {
    _characterId = vehicleVarName _unit;
};

if (_characterId isEqualTo "") exitWith {""};
toLower _characterId
