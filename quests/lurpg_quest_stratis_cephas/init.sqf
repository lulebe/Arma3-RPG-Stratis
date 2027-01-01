// Old Spiros fled from Agios Cephas to Agios Ioannis.
params ["_questId"];

[_questId, "elder"] call RPG_fnc_spawnQuestSet;

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[lurpg_quest_stratis_cephas_elder, _questId, "offer", "You're not from around here", [
    ["start", [
        ["No. I'm from Agios Cephas, up the road. Was. The soldiers came at night and put us out in our socks.", [_questId, "cephaschat1.ogg"] call RPG_fnc_questAudio],
        ["Throw them out. But listen: they won't just forget it. When they come back, someone has to be standing there.", [_questId, "cephaschat2.ogg"] call RPG_fnc_questAudio]
    ], [
        ["Someone will be.", "accept"],
        ["Not right now.", ""]
    ]],
    ["accept", [], [], {
        params ["_npc", "_player", "_questId"];
        [_npc, _questId, "offer"] call RPG_fnc_removeQuestDialogueTopic;
        [_questId, "active", _player] call RPG_fnc_setQuestStatus;
    }]
], _questId] call RPG_fnc_addQuestDialogueTopic;
