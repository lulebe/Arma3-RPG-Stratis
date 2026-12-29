// Clear the outpost south of the village.
params ["_questId", "_doneTasks"];

if !("outpost" in _doneTasks) then {
    [_questId, "outpost", "Clear the southern outpost", "Kill all enemies at the outpost south of the village.", RPG_quest_lurpg_quest_stratis_outpostsouth_main, "attack"]
        call RPG_fnc_addQuestTask;
    // True at once if the players cleared the outpost before taking the job.
    waitUntil { sleep 2; [_questId, "main"] call RPG_fnc_isQuestSetCleared };
    [_questId, "outpost", "succeeded"] call RPG_fnc_setQuestTaskState;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
