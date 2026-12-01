params [
    ["_characterId", "", [""]],
    ["_skillId", "", [""]]
];

if (!isServer) exitWith {[false, "Skills can only be purchased on the server."]};
if (_characterId isEqualTo "" || {_skillId isEqualTo ""}) exitWith {
    [false, "A character id and skill id are required."]
};

private _definitionIndex = RPG_skillDefinitions findIf {(_x select 0) isEqualTo _skillId};
if (_definitionIndex < 0) exitWith {[false, format ["Unknown skill '%1'.", _skillId]]};

private _skillDefinition = RPG_skillDefinitions select _definitionIndex;
_skillDefinition params ["_id", "_maxRank", "_prerequisites"];
private _record = RPG_characterStates getOrDefault [_characterId, [0, 1, 0, 0, [], [], []]];
private _skills = _record select 4;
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
if ((_record select 2) < _pointCost) exitWith {[false, "Not enough skill points."]};
if ((_record select 3) < _moneyCost) exitWith {[false, "Not enough money."]};

_record set [2, (_record select 2) - _pointCost];
_record set [3, (_record select 3) - _moneyCost];
if (_skillIndex < 0) then {
    _skills pushBack [_id, 1];
} else {
    (_skills select _skillIndex) set [1, _currentRank + 1];
};
_record set [4, _skills];
RPG_characterStates set [_characterId, _record];

diag_log format ["[RPG] Character '%1' purchased skill '%2' rank %3.", _characterId, _id, _currentRank + 1];
[_characterId] call RPG_fnc_markCampaignDirty;
[true, _currentRank + 1, _id]
