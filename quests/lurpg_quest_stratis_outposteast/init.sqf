// Victor offers this outpost once the first mission is finished.
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[_questId] spawn {
    params ["_questId"];
    waitUntil { sleep 5; (["lurpg_quest_stratis_firstmission"] call RPG_fnc_getQuestStatus) isEqualTo "completed" };

    [RPG_lu_npc_victor, _questId, "offer", "About the eastern outpost", [
        ["start", [
            ["There's a post east of the village. They're stopping everyone who tries to get through and taking whatever they like. Shut it down.", [_questId, "outposteastchat1.ogg"] call RPG_fnc_questAudio, 8.5]
        ], [
            ["I'll take care of it.", "accept"],
            ["Not right now.", "__menu"]
        ]],
        ["accept", [], [], {
            params ["_npc", "_player"];
            [_npc, "lurpg_quest_stratis_outposteast", "offer"] call RPG_fnc_removeQuestDialogueTopic;
            ["lurpg_quest_stratis_outposteast", "active", _player] call RPG_fnc_setQuestStatus;
        }]
    ], [], {
        (["lurpg_quest_stratis_outposteast"] call RPG_fnc_getQuestStatus) isEqualTo "available"
    }] call RPG_fnc_addQuestDialogueTopic;
};
