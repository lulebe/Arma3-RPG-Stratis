// Server, scheduled: sets up "Ask the Neighbours". Three neighbours say what they know about a small crime.
// One of them did it, and what they say gives him away. Players name one to the giver, who believes them.
// Returns "" or the voice line ID of a failure.
params ["_giver", "_questId"];

private _spots = [];
for "_i" from 1 to 12 do {
    private _spot = [_giver, 150, 25] call RPG_fnc_findCivilianQuestPosition;
    if (
        _spot isNotEqualTo [] &&
        {(_spots findIf {((_x select 0) distance2D (_spot select 0)) < 15}) < 0}
    ) then {
        _spots pushBack _spot;
    };
    if (count _spots isEqualTo 3) exitWith {};
};
if (count _spots < 3) exitWith {"fail_location"};

(selectRandom RPG_civilianCases) params ["_crime", "_statements", "_solution"];
private _names = (RPG_civilianNames call BIS_fnc_arrayShuffle) select [0, 3];
private _uniforms = (RPG_civilianUniforms call BIS_fnc_arrayShuffle) select [0, 3];
private _headgear = (RPG_civilianHeadgear call BIS_fnc_arrayShuffle) select [0, 3];
// The first one did it, and %4 in the texts are his clothes.
private _textValues = _names + [format ["%1 and %2", (_uniforms select 0) select 1, (_headgear select 0) select 1]];

private _people = [];
{
    _x params ["_position", "_direction"];
    private _name = _names select _forEachIndex;
    _people pushBack ([
        _questId, _position, _direction, _name,
        (_uniforms select _forEachIndex) select 0, (_headgear select _forEachIndex) select 0
    ] call RPG_fnc_spawnQuestCivilian);
    [_questId, _position, _name] call RPG_fnc_addCivilianQuestMarker;
} forEach _spots;

// In another order than above, which would give away who did it.
private _shownPeople = _people call BIS_fnc_arrayShuffle;
private _shownNames = _shownPeople apply {[_x] call RPG_fnc_getDialogueName};
private _intro = format (["%1 Talk to %2, %3 and %4.", _crime] + _shownNames);

{
    [
        _x,
        _questId,
        "ask",
        "Do you know what happened?",
        {
            params ["_person", "_player", "_args"];
            _args params ["_giver", "_questId", "_statement", "_shownPeople", "_intro"];
            [_person, _statement] call RPG_fnc_dialogueSay;
            [_player] call RPG_fnc_endDialogue;
            if ((_person getVariable ["RPG_witnessNote", ""]) isNotEqualTo "") exitWith {};

            // The objective collects what everyone said.
            _person setVariable ["RPG_witnessNote", format ["%1: ""%2""", [_person] call RPG_fnc_getDialogueName, _statement]];
            private _notes = _shownPeople apply {_x getVariable ["RPG_witnessNote", ""]};
            private _nextIndex = _notes find "";
            private _next = if (_nextIndex < 0) then {_giver} else {_shownPeople select _nextIndex};
            private _text = ([_intro] + (_notes - [""])) joinString " ";
            if (_nextIndex < 0) then {_text = _text + " Go back and say who did it."};
            [_questId, _text, getPosATL _next] call RPG_fnc_setCivilianQuestTask;
        },
        [_giver, _questId, format ([_statements select _forEachIndex] + _textValues), _shownPeople, _intro]
    ] call RPG_fnc_addQuestDialogueTopic;
} forEach _people;

[
    _giver,
    _questId,
    "accuse",
    "I know who did it.",
    {
        params ["_giver", "_player", "_args"];
        _args params ["_questId", "_shownNames", "_culprit", "_solution"];
        private _options = _shownNames apply {[_x, format ["It was %1.", _x]]};
        _options pushBack ["later", "I have to think about it."];
        private _picked = [_player, _options] call RPG_fnc_dialogueAsk;
        if (_picked in ["", "later"]) exitWith {};

        if (_picked isEqualTo _culprit) then {
            [_giver, _solution] call RPG_fnc_dialogueSay;
            [_player] call RPG_fnc_endDialogue;
            [_giver, _questId, _player] call RPG_fnc_finishCivilianQuest;
        } else {
            [_giver, "witness_wrong"] call RPG_fnc_civilianSay;
            [_player] call RPG_fnc_endDialogue;
            [_giver, _questId, "wrong neighbour accused"] call RPG_fnc_failCivilianQuest;
        };
    },
    [_questId, _shownNames, _names select 0, format ([_solution] + _textValues), _people],
    {
        params ["", "", "_args"];
        ((_args select 4) findIf {(_x getVariable ["RPG_witnessNote", ""]) isEqualTo ""}) < 0
    }
] call RPG_fnc_addQuestDialogueTopic;

[_questId, _intro, getPosATL (_shownPeople select 0)] call RPG_fnc_setCivilianQuestTask;
[_giver, _intro] call RPG_fnc_dialogueSay;
""
