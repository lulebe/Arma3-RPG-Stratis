// Server, scheduled: sets up "Find a Lost Relative". He is in another town or smaller place. Players get his name, his
// clothes and a search area on the map, but not the place. Returns "" or the voice line ID of a failure.
params ["_giver", "_questId"];

private _town = [_giver, RPG_civilianRelativeMinDistance] call RPG_fnc_findCivilianTown;
if (_town isEqualTo []) exitWith {"fail_location"};
_town params ["_townName", "_position", "_direction"];

private _name = selectRandom RPG_civilianNames;
private _relation = selectRandom RPG_civilianRelations;
(selectRandom RPG_civilianUniforms) params ["_uniform", "_uniformText"];
(selectRandom RPG_civilianHeadgear) params ["_headgear", "_headgearText"];
private _relative = [_questId, _position, _direction, _name, _uniform, _headgear] call RPG_fnc_spawnQuestCivilian;

[
    _relative,
    _questId,
    "found",
    format ["Are you %1?", _name],
    {
        params ["_relative", "_player", "_args"];
        _args params ["_giver", "_questId", "_relation", "_story"];
        _story params ["_text", "_isHiding"];

        [_relative, format [_text, RPG_civilianHushMoney]] call RPG_fnc_dialogueSay;
        private _options = [["call", format ["Your %1 is worried. Please talk to him.", _relation]]];
        if (_isHiding) then {
            _options pushBack ["hide", "Fine. I never saw you."];
        };
        switch ([_player, _options] call RPG_fnc_dialogueAsk) do {
            case "call": {
                [_relative, "relative_call"] call RPG_fnc_civilianSay;
                [_player] call RPG_fnc_endDialogue;
                [_giver, _questId, _player] call RPG_fnc_finishCivilianQuest;
            };
            case "hide": {
                [_relative, "relative_hide"] call RPG_fnc_civilianSay;
                [_player] call RPG_fnc_endDialogue;
                [_giver, _questId, _player, RPG_civilianHushMoney, 0] call RPG_fnc_finishCivilianQuest;
            };
        };
    },
    [_giver, _questId, _relation, selectRandom RPG_civilianRelativeStories]
] call RPG_fnc_addQuestDialogueTopic;

// The circle contains him, but he is not in its middle.
private _centre = _position getPos [random (RPG_civilianSearchRadius * 0.8), random 360];
[_questId, _centre, "", RPG_civilianSearchRadius] call RPG_fnc_addCivilianQuestMarker;
private _clothes = format ["%1 and %2", _uniformText, _headgearText];
[
    _questId,
    format ["Find %1 in %2. He wears %3. The map shows only the area to search.", _name, _townName, _clothes],
    _centre
] call RPG_fnc_setCivilianQuestTask;

[
    _giver,
    format ["%1 is my %2. He went to %3. When he left, he wore %4.", _name, _relation, _townName, _clothes]
] call RPG_fnc_dialogueSay;
""
