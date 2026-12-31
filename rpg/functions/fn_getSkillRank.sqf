// Returns the rank of a skill, 0 if it is not trained. Without a character ID it is the rank of the player
// at this machine. Server code passes the ID of the character it means.
params [["_skillId", ""], ["_characterId", ""]];

if (_skillId isEqualTo "") exitWith {0};

private _character = if (_characterId isEqualTo "") then {
    missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew]
} else {
    RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew]
};
private _skillRanks = [_character, "skills", []] call RPG_fnc_characterRecordGet;
private _skillIndex = _skillRanks findIf {
    (_x param [0, ""]) isEqualTo _skillId
};
if (_skillIndex < 0) exitWith {0};

private _rank = (_skillRanks select _skillIndex) param [1, 0];
if !(_rank isEqualType 0) exitWith {0};
_rank max 0
