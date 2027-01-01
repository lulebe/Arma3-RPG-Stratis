// Victor offers this outpost once the first mission is finished.
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[_questId] spawn {
    params ["_questId"];
    waitUntil { sleep 5; (["lurpg_quest_stratis_firstmission"] call RPG_fnc_getQuestStatus) isEqualTo "completed" };

    [RPG_lu_npc_victor, _questId, "offer", "About the northern outpost", [
        ["start", [
            ["Up north they've got another one. My buddy says they're keeping an eye on every boat out of here. Time to poke those eyes out!", [_questId, "outpostnorthchat1.ogg"] call RPG_fnc_questAudio, 8.8]
        ], [
            ["I'll take care of it.", "accept"],
            ["Not right now.", "__menu"]
        ]],
        ["accept", [], [], {
            params ["_npc", "_player"];
            [_npc, "lurpg_quest_stratis_outpostnorth", "offer"] call RPG_fnc_removeQuestDialogueTopic;
            ["lurpg_quest_stratis_outpostnorth", "active", _player] call RPG_fnc_setQuestStatus;
        }]
    ], [], {
        (["lurpg_quest_stratis_outpostnorth"] call RPG_fnc_getQuestStatus) isEqualTo "available"
    }] call RPG_fnc_addQuestDialogueTopic;
};
