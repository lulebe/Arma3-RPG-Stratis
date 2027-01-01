// Server, scheduled: the standard "offer a quest" dialogue path: says the briefing, then the quest is active.
// RPG_fnc_addQuestOfferTopic uses it as a topic handler.
//   [_source, _player, _questId] call RPG_fnc_dialogueQuestOffer
params [["_source", objNull], ["_player", objNull], ["_questId", ""]];

private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_definitionIndex < 0) exitWith {};
private _definition = RPG_questDefinitions select _definitionIndex;
private _briefing = _definition param [10, ""];

if (_briefing isNotEqualTo "") then {
    [_source, _briefing] call RPG_fnc_dialogueSay;
};

private _result = [_questId, _player] call RPG_fnc_startQuest;
if (_result select 0) then {
    [_player] call RPG_fnc_endDialogue;
} else {
    private _banner = [_questId, "notStarted", _definition select 1, _result select 1];
    if (local _player) then {
        _banner call RPG_fnc_showQuestBanner;
    } else {
        _banner remoteExecCall ["RPG_fnc_showQuestBanner", _player];
    };
};
