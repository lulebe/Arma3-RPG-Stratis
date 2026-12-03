params [["_characterId", ""], ["_skillId", ""]];

if (!isServer) exitWith {[false, "Skills can only be purchased on the server."]};
if (_characterId isEqualTo "" || {_skillId isEqualTo ""}) exitWith {
    [false, "A character id and skill id are required."]
};

private _definitionIndex = RPG_skillDefinitions findIf {(_x select 0) isEqualTo _skillId};
if (_definitionIndex < 0) exitWith {[false, format ["Unknown skill '%1'.", _skillId]]};

private _skillDefinition = RPG_skillDefinitions select _definitionIndex;
_skillDefinition params ["_id", "_maxRank", "_prerequisites"];
private _record = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
private _skills = [_record, "skills", []] call RPG_fnc_characterRecordGet;
private _skillIndex = _skills findIf {(_x select 0) isEqualTo _id};
private _currentRank = if (_skillIndex < 0) then {0} else {(_skills select _skillIndex) select 1};

if (_currentRank >= _maxRank) exitWith {[false, "This skill is already at maximum rank."]};
private _missingPrerequisite = _prerequisites findIf {
    private _prerequisite = _x;
    private _index = _skills findIf {(_x select 0) isEqualTo _prerequisite};
    _index < 0 || {((_skills select _index) select 1) < 1}
};
if (_missingPrerequisite >= 0) exitWith {
    [false, format ["A prerequisite for '%1' is not unlocked.", _id]]
};
([_id, _currentRank + 1] call RPG_fnc_getSkillCost) params ["_pointCost", "_moneyCost"];
if (([_record, "skillPoints", 0] call RPG_fnc_characterRecordGet) < _pointCost) exitWith {[false, "Not enough skill points."]};
if (([_record, "money", 0] call RPG_fnc_characterRecordGet) < _moneyCost) exitWith {[false, "Not enough money."]};

[_record, "skillPoints", ([_record, "skillPoints", 0] call RPG_fnc_characterRecordGet) - _pointCost] call RPG_fnc_characterRecordSet;
[_record, "money", ([_record, "money", 0] call RPG_fnc_characterRecordGet) - _moneyCost] call RPG_fnc_characterRecordSet;
if (_skillIndex < 0) then {
    _skills pushBack [_id, 1];
} else {
    (_skills select _skillIndex) set [1, _currentRank + 1];
};
[_record, "skills", _skills] call RPG_fnc_characterRecordSet;
RPG_characterStates set [_characterId, _record];

if (_id isEqualTo "medical") then {
    private _playerIndex = allPlayers findIf {
        ([_x] call RPG_fnc_getCharacterId) isEqualTo _characterId
    };
    if (_playerIndex >= 0) then {
        private _player = allPlayers select _playerIndex;
        [_player] call RPG_fnc_refreshReviveHoldActions;
    };
};

diag_log format ["[RPG] Character '%1' purchased skill '%2' rank %3.", _characterId, _id, _currentRank + 1];
[_characterId] call RPG_fnc_markCampaignDirty;
[true, _currentRank + 1, _id]
