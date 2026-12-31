params ["_newUnit", "_oldUnit"];

private _characterId = [_oldUnit] call RPG_fnc_getCharacterId;
if (_characterId isNotEqualTo "") then {
    _newUnit setVariable ["RPG_characterId", _characterId, true];
};
// Unit variables carry over to the new body, but actions and the regeneration loop do not.
{
    _newUnit setVariable _x;
} forEach [
    ["RPG_menuActionAdded", false],
    ["RPG_selfReviveHoldActionAdded", false],
    ["RPG_selfReviveHoldActionId", -1],
    ["RPG_medicalRegenStarted", false],
    ["RPG_localDowned", false],
    ["RPG_skillRepairTraitApplied", -1]
];
_newUnit setVariable ["RPG_isDowned", false, true];
// Before the medical setup, which adds a First Aid Kit if there is none.
[_newUnit] call RPG_fnc_restorePlayerGear;
[] call RPG_fnc_addPlayerMenuAction;
[_newUnit] call RPG_fnc_initMedicalUnit;
[_newUnit] call RPG_fnc_initSkillSystem;
[_newUnit] call RPG_fnc_addSearchAction;
[_newUnit] call RPG_fnc_refreshReviveHoldActions;

// Arma tasks belong to the old body: show them again on the new one without notifications.
if !(isNil "RPG_clientTaskObjects") then {
    {
        _newUnit removeSimpleTask ((RPG_clientTaskObjects get _x) select 0);
    } forEach (keys RPG_clientTaskObjects);
    RPG_clientTaskObjects = createHashMap;
    [true] call RPG_fnc_syncTaskPresentation;
};
