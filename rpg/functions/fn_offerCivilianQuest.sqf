// Server, scheduled: offers a civilian's one runtime quest to a player. The kind is picked at
// random the first time and stays the same when players ask again.
params [["_civilian", objNull], ["_player", objNull]];

if (!isServer || {isNull _civilian} || {isNull _player}) exitWith {};

if (_civilian getVariable ["RPG_civilianQuestActive", false]) exitWith {
    [_civilian, "busy"] call RPG_fnc_civilianSay;
    [_player] call RPG_fnc_endDialogue;
};
RPG_civilianQuestSerial = RPG_civilianQuestSerial + 1;
private _type = _civilian getVariable ["RPG_civilianQuestType", ""];
if (_type isEqualTo "") then {
    private _types = RPG_civilianQuestTypes;
    // Without training, the player who asks could not drive the car.
    if ((["driving", [_player] call RPG_fnc_getCharacterId] call RPG_fnc_getSkillRank) < 1) then {
        _types = _types - ["car"];
    };
    _type = selectRandom _types;
    _civilian setVariable ["RPG_civilianQuestType", _type];
};
private _questId = format ["civilian_%1_%2", _type, RPG_civilianQuestSerial];
private _name = switch (_type) do {
    case "donate": {"A Local Need"};
    case "message": {"Carry a Short Message"};
    case "bag": {"Recover a Dropped Bag"};
    case "scout": {"Check a Nearby Location"};
    case "relative": {"Find a Lost Relative"};
    case "witness": {"Ask the Neighbours"};
    case "dispute": {"Settle a Dispute"};
    case "escort": {"Escort to Safety"};
    case "medicine": {"Urgent Medicine"};
    case "suitcase": {"The Buried Suitcase"};
    case "car": {"Bring My Car Home"};
    default {"Civilian Errand"};
};
private _briefing = format [
    (RPG_civilianVoiceLines get format ["offer_%1", _type]) select 0,
    RPG_civilianQuestDonateAmount
];
private _reward = RPG_civilianQuestRewards getOrDefault [_type, [10, 25]];
[_civilian, format ["offer_%1", _type]] call RPG_fnc_civilianSay;
private _options = [
    ["accept", format ["Accept: %1", _name]],
    ["decline", "Not now."]
];
private _picked = [_player, _options, "Can you help?"] call RPG_fnc_dialogueAsk;
if (_picked isEqualTo "decline" || {_picked isEqualTo ""}) exitWith {
    [_civilian, "decline"] call RPG_fnc_civilianSay;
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
    // Setup failures are voice line IDs, anything else is plain text.
    private _reason = _result select 1;
    // Without a place or person for this kind of quest, the next try picks again.
    if (_reason in ["fail_location", "fail_person"]) then {
        _civilian setVariable ["RPG_civilianQuestType", ""];
    };
    if (_reason in RPG_civilianVoiceLines) then {
        [_civilian, _reason] call RPG_fnc_civilianSay;
    } else {
        [_civilian, _reason] call RPG_fnc_dialogueSay;
    };
};
[_player] call RPG_fnc_endDialogue;
