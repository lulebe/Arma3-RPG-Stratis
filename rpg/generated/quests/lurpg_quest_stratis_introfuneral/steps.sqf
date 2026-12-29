// Attend the funeral. The speech is started by the init field of the pastor in Eden.
params ["_questId", "_doneTasks"];

if !("funeral" in _doneTasks) then {
    [_questId, "funeral", "Attend the funeral", "Pay your respects and listen to the pastor.", RPG_quest_lurpg_quest_stratis_introfuneral_main, "move"]
        call RPG_fnc_addQuestTask;
};

if !([_questId, "main"] call RPG_fnc_waitForQuestSet) exitWith {};

private _pastor = missionNamespace getVariable ["RPG_quest_lurpg_quest_stratis_introfuneral_pastor", objNull];

if !("funeral" in _doneTasks) then {
    if !([_pastor] call RPG_fnc_waitForAmbientSpeech) exitWith {};
    [_questId, "funeral", "succeeded"] call RPG_fnc_setQuestTaskState;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
// Start the next story quest.
["lurpg_quest_stratis_joinresistance", "active"] call RPG_fnc_setQuestStatus;
