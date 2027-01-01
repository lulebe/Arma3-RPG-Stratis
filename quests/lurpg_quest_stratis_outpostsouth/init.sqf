// Victor offers this outpost once the first mission is finished.
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[_questId] spawn {
    params ["_questId"];
    waitUntil { sleep 5; (["lurpg_quest_stratis_firstmission"] call RPG_fnc_getQuestStatus) isEqualTo "completed" };

    [RPG_lu_npc_victor, _questId, "offer", "About the southern outpost", [
        ["start", [
            ["Then there's the one down south. Nobody can go anywhere without them knowing. Clear them out and we can breathe again.", [_questId, "outpostsouthchat1.ogg"] call RPG_fnc_questAudio, 7.8]
        ], [
            ["I'll take care of it.", "accept"],
            ["Not right now.", "__menu"]
        ]],
        ["accept", [], [], {
            params ["_npc", "_player"];
            [_npc, "lurpg_quest_stratis_outpostsouth", "offer"] call RPG_fnc_removeQuestDialogueTopic;
            ["lurpg_quest_stratis_outpostsouth", "active", _player] call RPG_fnc_setQuestStatus;
        }]
    ], [], {
        (["lurpg_quest_stratis_outpostsouth"] call RPG_fnc_getQuestStatus) isEqualTo "available"
    }] call RPG_fnc_addQuestDialogueTopic;
};
