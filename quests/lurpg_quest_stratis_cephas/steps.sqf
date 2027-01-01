// Clear Agios Cephas, hold it against the counterattack and report to Spiros.
params ["_questId", "_doneTasks"];

if !("clear" in _doneTasks) then {
    [_questId, "clear", "Clear Agios Cephas", "Drive the soldiers out of the village.", RPG_quest_lurpg_quest_stratis_cephas_main, "attack"]
        call RPG_fnc_addQuestTask;
    waitUntil { sleep 2; [_questId, "main"] call RPG_fnc_isQuestSetCleared };
    [_questId, "clear", "succeeded"] call RPG_fnc_setQuestTaskState;
};

if !("hold" in _doneTasks) then {
    [_questId, "hold", "Hold the village", "Defeat the counterattack that is coming down the road from the north-east.", RPG_quest_lurpg_quest_stratis_cephas_main, "defend"]
        call RPG_fnc_addQuestTask;
    // Gives the players time to take cover, and the ones who left time to come back.
    waitUntil { sleep 3; allPlayers findIf {alive _x && {_x inArea RPG_quest_lurpg_quest_stratis_cephas_main}} >= 0 };
    [
        "COUNTERATTACK",
        "They are coming down the road from the north-east. Take cover!",
        "rpg\ui\images\talk_ca.paa",
        [0.92, 0.42, 0.34, 1]
    ] call RPG_fnc_showNoticeToAll;
    sleep 60;
    [_questId, "qrf"] call RPG_fnc_spawnQuestSet;
    waitUntil { sleep 3; [_questId, "qrf"] call RPG_fnc_isQuestSetCleared };
    [_questId, "hold", "succeeded"] call RPG_fnc_setQuestTaskState;
};

if !("report" in _doneTasks) then {
    [_questId, "report", "Tell Spiros", "Tell Spiros that his village is free.", lurpg_quest_stratis_cephas_elder, "talk"]
        call RPG_fnc_addQuestTask;

    [lurpg_quest_stratis_cephas_elder, _questId, "report", "You can go home", [
        ["start", [
            ["We heard the shooting from here. And then it stopped, and it was you who came walking.", [_questId, "cephaschat3.ogg"] call RPG_fnc_questAudio],
            ["Everybody put something in the hat. It isn't much, but it's from all of us.", [_questId, "cephaschat4.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "report"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "report", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "report"] call RPG_fnc_waitForQuestTask;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
