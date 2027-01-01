// Nikos offers this once his workshop is his again.
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[_questId] spawn {
    params ["_questId"];
    waitUntil { sleep 5; (["lurpg_quest_stratis_factory"] call RPG_fnc_getQuestStatus) isEqualTo "completed" };

    [lurpg_quest_stratis_factory_owner, _questId, "offer", "Anything else bothering you?", [
        ["start", [
            ["Now that you ask. Every week a truck comes round the middle of the island and collects 'protection money'. Protection from what? From them!", [_questId, "paymasterchat1.ogg"] call RPG_fnc_questAudio],
            ["Two armed cars and the money truck. Stop them and bring the strongbox's worth back into honest pockets. Starting with yours.", [_questId, "paymasterchat2.ogg"] call RPG_fnc_questAudio]
        ], [
            ["I'll pay them a visit.", "accept"],
            ["Not right now.", "__menu"]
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
