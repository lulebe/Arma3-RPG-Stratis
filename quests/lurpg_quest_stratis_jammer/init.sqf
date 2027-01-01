// Victor offers the jammer once the first mission is finished.
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

[_questId] spawn {
    params ["_questId"];
    waitUntil { sleep 5; (["lurpg_quest_stratis_firstmission"] call RPG_fnc_getQuestStatus) isEqualTo "completed" };

    [RPG_lu_npc_victor, _questId, "offer", "Any trouble with the radios?", [
        ["start", [
            ["Trouble? Nobody can reach anybody. They've set up some jamming box at the old air station, Mike-26, up in the middle of the island.", [_questId, "jammerchat1.ogg"] call RPG_fnc_questAudio],
            ["Blow it up and our radios work again. The place is full of soldiers, so don't go in loud if you don't have to.", [_questId, "jammerchat2.ogg"] call RPG_fnc_questAudio]
        ], [
            ["I'll blow it up.", "accept"],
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
