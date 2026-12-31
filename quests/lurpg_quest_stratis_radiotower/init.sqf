// Creates Giorgos's station and offers the job.
params ["_questId"];

// Does nothing once the quest has ended. Giorgos is gone then, but the station and the tower have RPG_keepAfterQuest.
[_questId, "station"] call RPG_fnc_spawnQuestSet;


private _status = [_questId] call RPG_fnc_getQuestStatus;
if (_status isEqualTo "completed") then {
    // The tower is destroyed in Eden, but Giorgos has rebuilt it.
    lurpg_quest_stratis_radiotower_tower setDamage 0;
    lurpg_quest_stratis_radiotower_tower allowDamage false;
};
if (_status isNotEqualTo "available") exitWith {};

[lurpg_quest_stratis_radiotower_operator, _questId, "offer", "What happened to your tower?", [
    ["start", [
        ["Hey. I'm Giorgos, I run the radio station here. Or I did, before they blew up my tower. They don't want anyone on Stratis hearing anything but their orders. I can rebuild it, but I need supplies.", [_questId, "radiotowerchat1.ogg"] call RPG_fnc_questAudio, 12.7]
    ], [
        ["I'll get you those supplies.", "accept"],
        ["Not right now.", ""]
    ]],
    ["accept", [
        ["They've got some construction supplies, I'll mark the spot on your map. Bring them to me. But be careful, there are enemies there too.", [_questId, "radiotowerchat2.ogg"] call RPG_fnc_questAudio, 7.7]
    ], [], {
        params ["_npc", "_player"];
        [_npc, "lurpg_quest_stratis_radiotower", "offer"] call RPG_fnc_removeQuestDialogueTopic;
        ["lurpg_quest_stratis_radiotower", "active", _player] call RPG_fnc_setQuestStatus;
    }]
]] call RPG_fnc_addQuestDialogueTopic;
