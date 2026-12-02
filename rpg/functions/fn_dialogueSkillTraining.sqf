// Server, scheduled: the standard "learn a skill" dialogue path. Use it as (or from)
// a topic handler; registerSkillTeacher does this for you.
// Lists only the next rank of each skill the player can currently learn (prerequisites
// met), with its skill point and money price (RPG_skillCosts in config.sqf); entries
// the player cannot afford are greyed out. Picking one trains it, closes the dialogue
// and shows a "skill learned" notification.
//   [_npc, _player, _skillIds] call RPG_fnc_dialogueSkillTraining
params [
    ["_npc", objNull, [objNull]],
    ["_player", objNull, [objNull]],
    ["_skillIds", [], [[]]]
];

private _characterId = _player getVariable ["RPG_characterId", ""];
if (_characterId isEqualTo "") exitWith {};

private _record = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
private _points = [_record, "skillPoints", 0] call RPG_fnc_characterRecordGet;
private _money = [_record, "money", 0] call RPG_fnc_characterRecordGet;
private _skills = [_record, "skills", []] call RPG_fnc_characterRecordGet;

private _entries = [];
{
    private _skillId = _x;
    private _definition = RPG_skillDefinitions select (RPG_skillDefinitions findIf {(_x select 0) isEqualTo _skillId});
    _definition params ["", "_maxRank", "_prerequisites"];
    private _rankIndex = _skills findIf {(_x select 0) isEqualTo _skillId};
    private _rank = if (_rankIndex < 0) then {0} else {(_skills select _rankIndex) select 1};

    private _prerequisitesMet = (_prerequisites findIf {
        private _prerequisite = _x;
        private _index = _skills findIf {(_x select 0) isEqualTo _prerequisite};
        _index < 0 || {((_skills select _index) select 1) < 1}
    }) < 0;

    if (_rank < _maxRank && {_prerequisitesMet}) then {
        ([_skillId, _rank + 1] call RPG_fnc_getSkillCost) params ["_pointCost", "_moneyCost"];
        private _reasons = [];
        if (_points < _pointCost) then {_reasons pushBack "Not enough skill points."};
        if (_money < _moneyCost) then {_reasons pushBack "Not enough money."};
        _entries pushBack [
            _skillId,
            format [
                "%1, rank %2   -   %3 skill point(s), %4 money",
                RPG_skillNames getOrDefault [_skillId, _skillId], _rank + 1, _pointCost, _moneyCost
            ],
            _reasons isEqualTo [],
            _reasons joinString " "
        ];
    };
} forEach _skillIds;

if (_entries isEqualTo []) exitWith {
    [_npc, "I have nothing more to teach you."] call RPG_fnc_dialogueSay;
};

_entries pushBack ["__back", "Back"];
_entries pushBack ([] call RPG_fnc_dialogueEndOption);
private _picked = [
    _player, _entries,
    format ["Which skill do you want to learn?   (Skill points: %1,  Money: %2)", _points, _money]
] call RPG_fnc_dialogueAsk;
if (_picked in ["", "__back"]) exitWith {};

private _result = [_characterId, _picked] call RPG_fnc_purchaseSkill;
if (_result select 0) then {
    [_characterId] call RPG_fnc_publishState;
};
[_player] call RPG_fnc_endDialogue;
if (local _player) then {
    [_result] call RPG_fnc_skillPurchaseResult;
} else {
    [_result] remoteExecCall ["RPG_fnc_skillPurchaseResult", _player];
};
