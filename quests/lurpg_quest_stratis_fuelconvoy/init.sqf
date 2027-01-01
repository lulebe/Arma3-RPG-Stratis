// Carlo offers the fuel convoy once the first mission is finished.
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[_questId] spawn {
    params ["_questId"];
    waitUntil { sleep 5; (["lurpg_quest_stratis_firstmission"] call RPG_fnc_getQuestStatus) isEqualTo "completed" };

    [RPG_lu_npc_Carlo, _questId, "offer", "You look worried", [
        ["start", [
            ["Worried? My tractor's been standing for a week. There's not a drop of fuel for anyone who isn't wearing their uniform.", [_questId, "fuelconvoychat1.ogg"] call RPG_fnc_questAudio],
            ["Their fuel trucks drive round and round the east side, with an armoured car in front. If those trucks burn, their patrols stand still too.", [_questId, "fuelconvoychat2.ogg"] call RPG_fnc_questAudio]
        ], [
            ["Those trucks are history.", "accept"],
            ["Not right now.", "__menu"]
        ]],
        ["accept", [
            ["Bring something that cracks armour. And don't stand too close when they go up.", [_questId, "fuelconvoychat3.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "_player", "_questId"];
            [_npc, _questId, "offer"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "active", _player] call RPG_fnc_setQuestStatus;
        }]
    ], _questId, {
        params ["", "", "_questId"];
        ([_questId] call RPG_fnc_getQuestStatus) isEqualTo "available"
    }] call RPG_fnc_addQuestDialogueTopic;
};
