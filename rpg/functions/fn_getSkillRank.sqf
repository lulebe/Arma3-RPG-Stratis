params [["_skillId", "", [""]]];

if (_skillId isEqualTo "") exitWith {0};

private _character = missionNamespace getVariable [
    "RPG_clientCharacterState",
    [] call RPG_fnc_characterRecordNew
];
private _skillRanks = [_character, "skills", []] call RPG_fnc_characterRecordGet;
private _skillIndex = _skillRanks findIf {
    (_x param [0, ""]) isEqualTo _skillId
};
if (_skillIndex < 0) exitWith {0};

private _rank = (_skillRanks select _skillIndex) param [1, 0];
if !(_rank isEqualType 0) exitWith {0};
_rank max 0
