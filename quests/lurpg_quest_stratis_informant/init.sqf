// Victor learns of the informant once the radios work again.
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[_questId] spawn {
    params ["_questId"];
    waitUntil { sleep 5; (["lurpg_quest_stratis_jammer"] call RPG_fnc_getQuestStatus) isEqualTo "completed" };

    [RPG_lu_npc_victor, _questId, "offer", "Heard anything on the radio?", [
        ["start", [
            ["Yeah, and I wish I hadn't. Someone has been giving them names. Andreas Vellis. He used to sell us olive oil.", [_questId, "informantchat1.ogg"] call RPG_fnc_questAudio],
            ["Today he meets his CSAT handler at the transmitter yard, east of LZ Baldy. Kill the handler. Andreas... you look him in the eye first.", [_questId, "informantchat2.ogg"] call RPG_fnc_questAudio]
        ], [
            ["I'll be there.", "accept"],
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
