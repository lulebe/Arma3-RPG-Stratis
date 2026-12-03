params ["_newUnit", "_oldUnit"];

private _characterId = [_oldUnit] call RPG_fnc_getCharacterId;
if (_characterId isNotEqualTo "") then {
    _newUnit setVariable ["RPG_characterId", _characterId, true];
};
[] call RPG_fnc_addPlayerMenuAction;
[_newUnit] call RPG_fnc_initMedicalUnit;
[_newUnit] call RPG_fnc_initSkillSystem;
[_newUnit] call RPG_fnc_refreshReviveHoldActions;
