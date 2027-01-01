// Nikos waits down the road from his workshop. Once it is his again, he trades.
params ["_questId"];

[_questId, "owner"] call RPG_fnc_spawnQuestSet;

private _status = [_questId] call RPG_fnc_getQuestStatus;
if (_status isEqualTo "completed") then {
    [lurpg_quest_stratis_factory_owner, ["vehicle_drone", "gear_backpack"], "Ferrou Workshop"] call RPG_fnc_registerMerchant;
};
if (_status isNotEqualTo "available") exitWith {};

[lurpg_quest_stratis_factory_owner, _questId, "offer", "Why are you out on the road?", [
    ["start", [
        ["Because there are soldiers sleeping in my workshop! Nikos Ferrou. I built half the boats and pumps on this island up at Kill Farm.", [_questId, "factorychat1.ogg"] call RPG_fnc_questAudio],
        ["They walked in, threw me out and put a machine gun on my yard. Get them out, and please don't blow the place up.", [_questId, "factorychat2.ogg"] call RPG_fnc_questAudio]
    ], [
        ["I'll get you your workshop back.", "accept"],
        ["Not right now.", ""]
    ]],
    ["accept", [
        ["Bless you. When they're gone, start the generator in the yard, otherwise I can't do a thing.", [_questId, "factorychat3.ogg"] call RPG_fnc_questAudio]
    ], [], {
        params ["_npc", "_player", "_questId"];
        [_npc, _questId, "offer"] call RPG_fnc_removeQuestDialogueTopic;
        [_questId, "active", _player] call RPG_fnc_setQuestStatus;
    }]
], _questId] call RPG_fnc_addQuestDialogueTopic;
