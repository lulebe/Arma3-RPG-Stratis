// Victor offers the colonel once the three outposts and the jammer are dealt with.
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[_questId] spawn {
    params ["_questId"];
    waitUntil {
        sleep 5;
        [
            "lurpg_quest_stratis_outpostnorth",
            "lurpg_quest_stratis_outposteast",
            "lurpg_quest_stratis_outpostsouth",
            "lurpg_quest_stratis_jammer"
        ] findIf {([_x] call RPG_fnc_getQuestStatus) isNotEqualTo "completed"} < 0
    };

    [RPG_lu_npc_victor, _questId, "offer", "Who is giving the orders?", [
        ["start", [
            ["Funny you ask. The radios work now, and we've been listening. Everything comes from one man: a colonel named Rashidi.", [_questId, "colonelchat1.ogg"] call RPG_fnc_questAudio],
            ["He's the one who ordered what happened in Girna. He sits at Camp Rogain, in the north-east, with a whole company around him.", [_questId, "colonelchat2.ogg"] call RPG_fnc_questAudio],
            ["Kill him, and get whatever is on his laptop. This is for the three we buried.", [_questId, "colonelchat3.ogg"] call RPG_fnc_questAudio]
        ], [
            ["For the three we buried.", "accept"],
            ["I need to prepare.", "__menu"]
        ]],
        ["accept", [], [], {
            params ["_npc", "_player", "_questId"];
            [_npc, _questId, "offer"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "active", _player] call RPG_fnc_setQuestStatus;
        }]
    ], _questId, {
        params ["", "", "_questId"];
        ([_questId] call RPG_fnc_getQuestStatus) isEqualTo "available"
    }] call RPG_fnc_addQuestDialogueTopic;
};
