// Clear Tsoukalia, free Dimitris and tell Stavros.
params ["_questId", "_doneTasks"];

if !("free" in _doneTasks) then {
    [_questId, "captive"] call RPG_fnc_spawnQuestSet;
    [_questId, "free", "Free Dimitris", "Kill the soldiers in Tsoukalia and find Dimitris in one of the houses.", RPG_quest_lurpg_quest_stratis_fisherman_main, "help"]
        call RPG_fnc_addQuestTask;
    waitUntil { sleep 2; [_questId, "main"] call RPG_fnc_isQuestSetCleared };

    private _captive = lurpg_quest_stratis_fisherman_captive;
    [_questId, "free", _captive] call RPG_fnc_updateQuestTask;
    [_captive, _questId, "free", "Your brother sent me", [
        ["start", [
            ["Stavros sent you? Ha, that old worrier. I thought I'd be gutting fish for these pigs until I died.", [_questId, "fishermanchat4.ogg"] call RPG_fnc_questAudio],
            ["I'll slip home along the shore in the dark. Tell him I'm coming, and that he still owes me for the nets.", [_questId, "fishermanchat5.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "free"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "free", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "free"] call RPG_fnc_waitForQuestTask;
};

if !("tell" in _doneTasks) then {
    [_questId, "tell", "Tell Stavros", "Bring Stavros the news in Girna.", lurpg_quest_stratis_fisherman_brother, "talk"]
        call RPG_fnc_addQuestTask;

    [lurpg_quest_stratis_fisherman_brother, _questId, "tell", "Dimitris is on his way", [
        ["start", [
            ["He's alive? Thank God. Here, it's what we saved for a new net. He'll complain, and I don't care.", [_questId, "fishermanchat6.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "tell"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "tell", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "tell"] call RPG_fnc_waitForQuestTask;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
