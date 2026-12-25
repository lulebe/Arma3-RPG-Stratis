// Server, scheduled: offers one random runtime civilian quest to a player.
params [["_civilian", objNull], ["_player", objNull]];

if (!isServer || {isNull _civilian} || {isNull _player}) exitWith {};

if (_civilian getVariable ["RPG_civilianQuestActive", false]) exitWith {
    [_civilian, "I have nothing else for you right now."] call RPG_fnc_dialogueSay;
    [_player] call RPG_fnc_endDialogue;
};
RPG_civilianQuestSerial = RPG_civilianQuestSerial + 1;
private _type = selectRandom RPG_civilianQuestTypes;
private _questId = format ["civilian_%1_%2", _type, RPG_civilianQuestSerial];
private _name = switch (_type) do {
    case "donate": {"A Local Need"};
    case "message": {"Carry a Short Message"};
    case "bag": {"Recover a Dropped Bag"};
    case "scout": {"Check a Nearby Location"};
    default {"Civilian Errand"};
};
private _briefing = switch (_type) do {
    case "donate": {
        format ["A neighbour is in trouble and could use %1 credits.", RPG_civilianQuestDonateAmount]
    };
    case "message": {"Please take a short message to someone near the marked area."};
    case "bag": {"I dropped a bag near one of the houses. Find it and bring it back."};
    case "scout": {"Could you check a nearby location and tell me if it looks safe?"};
    default {"I could use a little help nearby."};
};
private _reward = RPG_civilianQuestRewards getOrDefault [_type, [10, 25]];
[_civilian, _briefing] call RPG_fnc_dialogueSay;
private _options = [
    ["accept", format ["Accept: %1", _name]],
    ["decline", "Not now."]
];
private _picked = [_player, _options, "Can you help?"] call RPG_fnc_dialogueAsk;
if (_picked isEqualTo "decline" || {_picked isEqualTo ""}) exitWith {
    [_civilian, "Then ask me again whenever you have time."] call RPG_fnc_dialogueSay;
    [_player] call RPG_fnc_endDialogue;
};

RPG_questDefinitions pushBack [
    _questId,
    _name,
    [],
    0,
    0,
    _reward select 0,
    _reward select 1,
    "",
    [],
    "",
    _briefing,
    "",
    true
];
RPG_questParticipants set [_questId, []];

private _result = [_questId, _civilian, _player, _type] call RPG_fnc_startCivilianQuest;
if !(_result select 0) then {
    [_civilian, _result select 1] call RPG_fnc_dialogueSay;
};
[_player] call RPG_fnc_endDialogue;
