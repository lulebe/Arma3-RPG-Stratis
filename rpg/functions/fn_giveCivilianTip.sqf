// Server, scheduled: a civilian tells a player about a random open quest with "simpleKillQuest" in its quest.json.
// That starts the quest, so its task shows all players where the place is. Returns false if no such quest is open.
//   [_civilian, _player] call RPG_fnc_giveCivilianTip
params ["_civilian", "_player"];

private _quests = RPG_questDefinitions select {
    (_x param [14, false]) && {([_x select 0] call RPG_fnc_getQuestStartProblem) isEqualTo ""}
};
if (_quests isEqualTo []) exitWith {false};

private _lineIds = (keys RPG_civilianVoiceLines) select {(_x find "tip_") isEqualTo 0};
[_civilian, selectRandom _lineIds] call RPG_fnc_civilianSay;
// Each civilian gives only one quest.
_civilian setVariable ["RPG_civilianOffersQuest", false, true];
[_civilian, "civilianquest:work"] call RPG_fnc_removeDialogueTopic;
[_player] call RPG_fnc_endDialogue;

// Does nothing if other players reached the place during the conversation, because the quest is active then.
[(selectRandom _quests) select 0, _player] call RPG_fnc_startQuest;
true
