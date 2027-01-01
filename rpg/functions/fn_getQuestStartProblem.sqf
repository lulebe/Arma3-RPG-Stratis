// Server: says why a quest cannot start now, as text for the players, or returns "" when it can.
//   [_questId] call RPG_fnc_getQuestStartProblem
params [["_questId", ""]];

private _definition = RPG_questDefinitions select (RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId});
_definition params ["", "_name", "_requirements", "_minProgress"];

private _state = [_questId] call RPG_fnc_getQuestStatus;
if (_state isNotEqualTo "available") exitWith {format ["Quest '%1' is already %2.", _name, _state]};

private _missingRequirement = _requirements findIf {
    (RPG_completedQuestIds getOrDefault [_x, false]) isNotEqualTo true
};
if (_missingRequirement >= 0) exitWith {
    format ["Quest '%1' has an incomplete prerequisite: '%2'.", _name, _requirements select _missingRequirement]
};

if (RPG_campaignProgress < _minProgress) exitWith {
    format ["Quest '%1' requires campaign progress %2.", _name, _minProgress]
};
""
