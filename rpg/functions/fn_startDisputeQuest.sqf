// Server, scheduled: sets up "Settle a Dispute". Two neighbours shout at each other. After hearing both, players
// find a fair solution, take a side for money, or pay. Returns "" or the voice line ID of a failure.
params ["_giver", "_questId"];

private _spot = [];
private _otherPosition = [];
for "_i" from 1 to 8 do {
    _spot = [_giver, 200, 35] call RPG_fnc_findCivilianQuestPosition;
    if (_spot isEqualTo []) exitWith {};
    _spot params ["_position", "_direction"];
    _otherPosition = (_position getPos [2.5, _direction + 90]) findEmptyPosition [0, 3, "C_man_1"];
    if (_otherPosition isNotEqualTo [] && {(_otherPosition distance2D _position) < 1.5}) then {
        _otherPosition = [];
    };
    if (_otherPosition isNotEqualTo []) exitWith {};
};
if (_spot isEqualTo [] || {_otherPosition isEqualTo []}) exitWith {"fail_location"};

private _positions = [_spot select 0, _otherPosition];
private _names = (RPG_civilianNames call BIS_fnc_arrayShuffle) select [0, 2];
(selectRandom RPG_civilianDisputes) params ["_shouts", "_statements", "_fairText", "_unfairText"];
private _solutions = [
    ["fair", format ([_fairText] + _names)],
    ["unfair", format ([_unfairText] + _names)]
] call BIS_fnc_arrayShuffle;

private _people = [];
{
    private _direction = _x getDir (_positions select (1 - _forEachIndex));
    private _person = [_questId, _x, _direction, _names select _forEachIndex] call RPG_fnc_spawnQuestCivilian;
    [_person, _shouts select _forEachIndex, 40, [4, 9]] call RPG_fnc_registerAmbientDialogue;
    _people pushBack _person;
} forEach _positions;

{
    private _person = _x;
    [
        _person,
        _questId,
        "listen",
        "What is this about?",
        {
            params ["_person", "", "_args"];
            [_person, _args select 0] call RPG_fnc_dialogueSay;
            _person setVariable ["RPG_disputeHeard", true];
        },
        [format ([_statements select _forEachIndex] + _names)]
    ] call RPG_fnc_addQuestDialogueTopic;

    [
        _person,
        _questId,
        "settle",
        "I have heard you both. Here is what we do.",
        {
            params ["_person", "_player", "_args"];
            _args params ["_giver", "_questId", "_people", "_names", "_solutions"];
            private _characterId = [_player] call RPG_fnc_getCharacterId;
            private _record = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
            private _canPay = ([_record, "money", 0] call RPG_fnc_characterRecordGet) >= RPG_civilianDisputePayment;

            private _picked = [_player, _solutions + [
                [_names select 0, format ["%1 is right.", _names select 0]],
                [_names select 1, format ["%1 is right.", _names select 1]],
                ["pay", format ["Here are %1 credits. Now stop shouting.", RPG_civilianDisputePayment], _canPay, "Not enough credits"],
                ["later", "I have to think about it."]
            ]] call RPG_fnc_dialogueAsk;
            if (_picked in ["", "later"]) exitWith {};
            // Another player may have settled it with the other neighbour meanwhile.
            if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "active") exitWith {
                [_player] call RPG_fnc_endDialogue;
            };

            private _other = _people select (1 - (_people find _person));
            switch (_picked) do {
                case "fair": {
                    [_person, "dispute_fair"] call RPG_fnc_civilianSay;
                    [_player] call RPG_fnc_endDialogue;
                    [_giver, _questId, _player, -1, 2 * RPG_civilianQuestReputation] call RPG_fnc_finishCivilianQuest;
                    [_other, "dispute_fair_other"] call RPG_fnc_civilianSay;
                };
                case "unfair": {
                    [_person, "dispute_unfair"] call RPG_fnc_civilianSay;
                    [_player] call RPG_fnc_endDialogue;
                    [_giver, _questId, "bad solution"] call RPG_fnc_failCivilianQuest;
                };
                case "pay": {
                    [_characterId, -RPG_civilianDisputePayment] call RPG_fnc_adjustMoney;
                    [_person, "dispute_paid"] call RPG_fnc_civilianSay;
                    [_player] call RPG_fnc_endDialogue;
                    [_giver, _questId, _player, 0] call RPG_fnc_finishCivilianQuest;
                };
                default {
                    private _isWinner = _picked isEqualTo ([_person] call RPG_fnc_getDialogueName);
                    [_person, ["dispute_lost", "dispute_won"] select _isWinner] call RPG_fnc_civilianSay;
                    [_player] call RPG_fnc_endDialogue;
                    [_giver, _questId, _player, RPG_civilianDisputeBribe, 0] call RPG_fnc_finishCivilianQuest;
                    [_other, ["dispute_won", "dispute_lost"] select _isWinner] call RPG_fnc_civilianSay;
                };
            };
        },
        [_giver, _questId, _people, _names, _solutions],
        {
            params ["", "", "_args"];
            ((_args select 2) findIf {!(_x getVariable ["RPG_disputeHeard", false])}) < 0
        }
    ] call RPG_fnc_addQuestDialogueTopic;
} forEach _people;

[
    _questId,
    format (["%1 and %2 are shouting at each other. Hear both sides, then settle it."] + _names),
    _spot select 0
] call RPG_fnc_setCivilianQuestTask;
""
