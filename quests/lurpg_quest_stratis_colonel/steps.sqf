// Kill the colonel at Camp Rogain, take his laptop, fight off the reaction force and report to Victor.
params ["_questId", "_doneTasks"];

if !("colonel" in _doneTasks) then {
    [_questId, "colonel", "Kill the colonel", "Colonel Rashidi is in the headquarters of Camp Rogain.", RPG_quest_lurpg_quest_stratis_colonel_main, "kill"]
        call RPG_fnc_addQuestTask;
    [_questId, "main"] call RPG_fnc_waitForQuestSet;
    waitUntil { sleep 2; !alive lurpg_quest_stratis_colonel_officer };
    [_questId, "colonel", "succeeded"] call RPG_fnc_setQuestTaskState;
};

if !("laptop" in _doneTasks) then {
    [_questId, "laptop", "Take the laptop", "Take the orders from the colonel's laptop in the headquarters.", RPG_quest_lurpg_quest_stratis_colonel_main, "search"]
        call RPG_fnc_addQuestTask;
    [_questId, "main"] call RPG_fnc_waitForQuestSet;
    private _laptop = lurpg_quest_stratis_colonel_laptop;
    [_questId, "laptop", _laptop] call RPG_fnc_updateQuestTask;

    [_laptop, "colonel_orders", "Take the orders", {
        params ["_object", "_player", "_questId"];
        if (([_questId, "laptop"] call RPG_fnc_getQuestTaskState) isNotEqualTo "assigned") exitWith {};
        [_object, "colonel_orders"] call RPG_fnc_removeInteractionOption;
        deleteVehicle _object;
        [_questId, "laptop", "succeeded"] call RPG_fnc_setQuestTaskState;
    }, _questId, 0, 4] call RPG_fnc_addInteractionOption;

    [_questId, "laptop"] call RPG_fnc_waitForQuestTask;
};

if !("qrf" in _doneTasks) then {
    [_questId, "qrf"] call RPG_fnc_spawnQuestSet;
    [
        "REACTION FORCE",
        "CSAT is sending soldiers from the east. Hold out!",
        "rpg\ui\images\talk_ca.paa",
        [0.92, 0.42, 0.34, 1]
    ] call RPG_fnc_showNoticeToAll;
    [_questId, "qrf", "Fight off the reaction force", "Kill the soldiers who come to avenge the colonel.", RPG_quest_lurpg_quest_stratis_colonel_main, "defend"]
        call RPG_fnc_addQuestTask;
    waitUntil { sleep 3; [_questId, "qrf"] call RPG_fnc_isQuestSetCleared };
    [_questId, "qrf", "succeeded"] call RPG_fnc_setQuestTaskState;
};

if !("report" in _doneTasks) then {
    [_questId, "report", "Report to Victor", "Bring Victor the colonel's orders.", RPG_lu_npc_victor, "talk"]
        call RPG_fnc_addQuestTask;

    [RPG_lu_npc_victor, _questId, "report", "Rashidi is dead", [
        ["start", [
            ["He's really dead? ... Then those three can rest now.", [_questId, "colonelchat4.ogg"] call RPG_fnc_questAudio],
            ["And these orders... they're bringing in more, by sea and by air. The island isn't free yet. But today they learned that we can reach anybody.", [_questId, "colonelchat5.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "report"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "report", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "report"] call RPG_fnc_waitForQuestTask;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
