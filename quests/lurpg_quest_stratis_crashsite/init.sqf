// The shot down NATO pilot hides in a lone house below the crash site.
params ["_questId"];

[_questId, "pilot"] call RPG_fnc_spawnQuestSet;

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[lurpg_quest_stratis_crashsite_pilot, _questId, "offer", "A NATO uniform, out here?", [
    ["start", [
        ["Lower your voice. Lieutenant Hale. My bird went down on the ridge north of here, and CSAT is crawling all over it.", [_questId, "crashsitechat1.ogg"] call RPG_fnc_questAudio],
        ["The flight recorder has every landing zone we used. If they crack it, people die. I can't walk that far on this leg. Can you get it?", [_questId, "crashsitechat2.ogg"] call RPG_fnc_questAudio]
    ], [
        ["I'll get your recorder.", "accept"],
        ["Not right now.", ""]
    ]],
    ["accept", [], [], {
        params ["_npc", "_player", "_questId"];
        [_npc, _questId, "offer"] call RPG_fnc_removeQuestDialogueTopic;
        [_questId, "active", _player] call RPG_fnc_setQuestStatus;
    }]
], _questId] call RPG_fnc_addQuestDialogueTopic;
