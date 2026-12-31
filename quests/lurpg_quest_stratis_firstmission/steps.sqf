// Return to Victor, clear the small outpost near the village, then report back to them.
params ["_questId", "_doneTasks"];

if !("victor" in _doneTasks) then {
    private _victor = RPG_lu_npc_victor;

    [_questId, "victor", "Return to Victor", "Take a look around the village. Talk to Victor when you are ready.", _victor, "talk"]
        call RPG_fnc_addQuestTask;

    [_victor, _questId, "ready", "I'm ready for my first mission", [
        ["start", [
            ["The bastards who killed our people have a small outpost, not far from the village. Hit that outpost. Take every last one of them out. Let them know this village hits back.", [_questId, "firstmissionchat1.ogg"] call RPG_fnc_questAudio, 13.1]
        ], [
            ["Consider it done.", "go"],
            ["Give me a bit more time.", ""]
        ]],
        ["go", [
            ["That's what I wanted to hear, man. I marked it on your map. Watch your ass out there. And come back in one piece.", [_questId, "firstmissionchat2.ogg"] call RPG_fnc_questAudio, 9.7]
        ], [], {
            params ["_npc"];
            [_npc, "lurpg_quest_stratis_firstmission", "ready"] call RPG_fnc_removeQuestDialogueTopic;
            ["lurpg_quest_stratis_firstmission", "victor", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ]] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "victor"] call RPG_fnc_waitForQuestTask;
};

if !("outpost" in _doneTasks) then {
    [_questId, "outpost", "Clear the outpost", "Kill all enemies at the outpost near the village.", RPG_quest_lurpg_quest_stratis_firstmission_main, "attack"]
        call RPG_fnc_addQuestTask;
    // True at once if the players cleared the outpost before Victor asked.
    waitUntil { sleep 2; [_questId, "main"] call RPG_fnc_isQuestSetCleared };
    [_questId, "outpost", "succeeded"] call RPG_fnc_setQuestTaskState;
};

if !("report" in _doneTasks) then {
    [_questId, "report", "Report to Victor", "Tell Victor the outpost is cleared.", RPG_lu_npc_victor, "talk"]
        call RPG_fnc_addQuestTask;

    [RPG_lu_npc_victor, _questId, "report", "The outpost is cleared", [
        ["start", [
            ["You actually did it! I knew you had it in you. Those bastards won't be pushing anyone around anymore.", [_questId, "firstmissionchat3.ogg"] call RPG_fnc_questAudio, 7.5],
            ["But don't get too comfortable. There are three more of their outposts around here, one east, one north and one south. Come talk to me about whichever one you want to hit.", [_questId, "firstmissionchat4.ogg"] call RPG_fnc_questAudio, 11.4]
        ], [], {
            params ["_npc"];
            [_npc, "lurpg_quest_stratis_firstmission", "report"] call RPG_fnc_removeQuestDialogueTopic;
            ["lurpg_quest_stratis_firstmission", "report", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ]] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "report"] call RPG_fnc_waitForQuestTask;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
