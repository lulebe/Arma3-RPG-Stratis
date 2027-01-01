// Kill the handler, decide what happens to Andreas and tell Victor.
params ["_questId", "_doneTasks"];

if !("handler" in _doneTasks) then {
    [_questId, "traitor"] call RPG_fnc_spawnQuestSet;
    [_questId, "handler", "Break up the meeting", "Kill the CSAT handler and his soldiers at the transmitter yard.", RPG_quest_lurpg_quest_stratis_informant_main, "attack"]
        call RPG_fnc_addQuestTask;
    waitUntil { sleep 2; [_questId, "main"] call RPG_fnc_isQuestSetCleared };
    [_questId, "handler", "succeeded"] call RPG_fnc_setQuestTaskState;
};

if !("andreas" in _doneTasks) then {
    [_questId, "traitor"] call RPG_fnc_spawnQuestSet;
    private _andreas = lurpg_quest_stratis_informant_andreas;
    [_questId, "andreas", "Deal with Andreas", "Andreas is hiding in the shed of the yard.", _andreas, "talk"]
        call RPG_fnc_addQuestTask;

    [_andreas, _questId, "decide", "Andreas Vellis?", [
        ["start", [
            ["Don't shoot! Please. They had my daughter's name. What would you have done?", [_questId, "informantchat3.ogg"] call RPG_fnc_questAudio],
            ["I have money, their money. Take it, and I'm on the next boat off this island. You'll never see me again.", [_questId, "informantchat4.ogg"] call RPG_fnc_questAudio]
        ], [
            ["Take the boat. Don't come back.", "spare"],
            ["You'll answer to Girna.", "judge"]
        ]],
        ["spare", [
            ["Thank you. Thank you, I won't forget this.", [_questId, "informantchat5.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "_player", "_questId"];
            [_questId, "spared"] call RPG_fnc_setQuestCheckpoint;
            [[_player] call RPG_fnc_getCharacterId, 1500] call RPG_fnc_addMoney;
            [_npc, _questId, "decide"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "andreas", "succeeded"] call RPG_fnc_setQuestTaskState;
        }],
        ["judge", [
            ["No... not Girna. They know my mother.", [_questId, "informantchat6.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_questId, "judged"] call RPG_fnc_setQuestCheckpoint;
            {
                [[_x] call RPG_fnc_getCharacterId, 400] call RPG_fnc_awardExperience;
            } forEach allPlayers;
            [_npc, _questId, "decide"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "andreas", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "andreas"] call RPG_fnc_waitForQuestTask;
    sleep 5;
    deleteVehicle _andreas;
};

if !("report" in _doneTasks) then {
    [_questId, "report", "Report to Victor", "Tell Victor what happened to Andreas.", RPG_lu_npc_victor, "talk"]
        call RPG_fnc_addQuestTask;

    private _isSpared = ((RPG_questCheckpoints getOrDefault [_questId, ["", []]]) select 0) isEqualTo "spared";
    private _line = if (_isSpared) then {
        ["You let him go? ... Hm. Maybe that's what makes us different from them. I hope you're right.", [_questId, "informantchat7.ogg"] call RPG_fnc_questAudio]
    } else {
        ["Good. The village will decide what he owes. Nobody else gets sold.", [_questId, "informantchat8.ogg"] call RPG_fnc_questAudio]
    };

    [RPG_lu_npc_victor, _questId, "report", "It's done", [
        ["start", [_line], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "report"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "report", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "report"] call RPG_fnc_waitForQuestTask;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
