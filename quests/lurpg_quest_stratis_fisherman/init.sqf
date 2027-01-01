// Stavros waits in Girna for his brother.
params ["_questId"];

[_questId, "brother"] call RPG_fnc_spawnQuestSet;

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[lurpg_quest_stratis_fisherman_brother, _questId, "offer", "Is something wrong?", [
    ["start", [
        ["My brother, Dimitris. He took the boat round to Tsoukalia three days ago and never came home.", [_questId, "fishermanchat1.ogg"] call RPG_fnc_questAudio],
        ["A neighbour says the soldiers took the whole hamlet and are keeping him there. Please, I have nobody else to ask.", [_questId, "fishermanchat2.ogg"] call RPG_fnc_questAudio]
    ], [
        ["I'll bring him home.", "accept"],
        ["Not right now.", ""]
    ]],
    ["accept", [
        ["Thank you. Please be careful, he's in there with them.", [_questId, "fishermanchat3.ogg"] call RPG_fnc_questAudio]
    ], [], {
        params ["_npc", "_player", "_questId"];
        [_npc, _questId, "offer"] call RPG_fnc_removeQuestDialogueTopic;
        [_questId, "active", _player] call RPG_fnc_setQuestStatus;
    }]
], _questId] call RPG_fnc_addQuestDialogueTopic;
