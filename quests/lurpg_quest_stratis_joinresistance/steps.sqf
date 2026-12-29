// Talk to Victor about the massacre and join the resistance.
params ["_questId", "_doneTasks"];

if !("victor" in _doneTasks) then {
    private _victor = RPG_lu_npc_victor;

    [_questId, "victor", "Talk to Victor", "Talk to Victor next to the graveyard about the massacre.", _victor, "talk"]
        call RPG_fnc_addQuestTask;

    // No "Goodbye" answer: after the last line, joining is the only choice.
    [_victor, _questId, "massacre", "Discuss the massacre", [
        ["start", [
            ["Yo, man! Have you seen the shit going on lately?!", [_questId, "joinresistancechat1.ogg"] call RPG_fnc_questAudio, 3.4],
            ["First they take over practically the whole island, and now they're killing our own villagers!", [_questId, "joinresistancechat2.ogg"] call RPG_fnc_questAudio, 5.5],
            ["Three people, man! Just like that! What the actual fuck?", [_questId, "joinresistancechat3.ogg"] call RPG_fnc_questAudio, 5],
            ["Look, me and a couple of friends have been talking. We're done sitting around waiting for someone else to save our asses.", [_questId, "joinresistancechat4.ogg"] call RPG_fnc_questAudio, 7],
            ["Those NATO guys?! Yeah, they don't know these villages, they don't know the people.", [_questId, "joinresistancechat5.ogg"] call RPG_fnc_questAudio, 5.6],
            ["We're getting some locals together, trying to organize a little resistance. Nothing fancy, but at least we're doing something.", [_questId, "joinresistancechat6.ogg"] call RPG_fnc_questAudio, 7.5],
            ["So, what do you say? Wanna help us kick these bastards off our island? Come on, man. You look like you know your way around a gun.", [_questId, "joinresistancechat7.ogg"] call RPG_fnc_questAudio, 10.2]
        ], [
            ["I'm in. I'll join you and your friends.", "join"]
        ]],
        ["join", [
            ["Hell yeah, man! I knew I could count on you.", [_questId, "joinresistancechat8.ogg"] call RPG_fnc_questAudio, 5.4],
            ["First thing, you're gonna need a gun. Buy one off me, I've got a few pistols stashed away.", [_questId, "joinresistancechat9.ogg"] call RPG_fnc_questAudio, 6.2],
            ["And there's a small cabin nearby you can use. Sleep there, keep your stuff there.", [_questId, "joinresistancechat10.ogg"] call RPG_fnc_questAudio, 5.8],
            ["Take a look around the village, get your bearings. Come back to me when you're ready for your first mission.", [_questId, "joinresistancechat11.ogg"] call RPG_fnc_questAudio, 5.9]
        ], [], {
            params ["_npc"];
            [_npc, "lurpg_quest_stratis_joinresistance", "massacre"] call RPG_fnc_removeQuestDialogueTopic;
            ["lurpg_quest_stratis_joinresistance", "victor", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ]] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "victor"] call RPG_fnc_waitForQuestTask;
};

// Reward: home_b belongs to all players without payment, like a bought home.
if !(RPG_ownedHomes getOrDefault ["home_b", false]) then {
    RPG_ownedHomes set ["home_b", true];
    private _home = RPG_homeLogicObjects getOrDefault ["home_b", objNull];
    if (!isNull _home) then {
        [_home] remoteExecCall ["RPG_fnc_removeHomeScrollAction", 0, true];
        private _rgb = RPG_homeOwnedSphereColor;
        (_home getVariable ["RPG_homeSphere", objNull]) setObjectTextureGlobal [
            0,
            format ["#(argb,8,8,3)color(%1,%2,%3,1,co)", _rgb select 0, _rgb select 1, _rgb select 2]
        ];
    };
    ["home_b"] call RPG_fnc_refreshHomeMarkers;
    [] call RPG_fnc_refreshHomeTerminals;
    [] call RPG_fnc_markCampaignDirty;

    private _homeName = (RPG_homes getOrDefault ["home_b", []]) param [1, "A home"];
    [
        "NEW HOME",
        format ["%1 is yours. It is marked on your map.", _homeName],
        "rpg\ui\images\home_ca.paa",
        [0.52, 0.84, 0.5, 1],
        "TaskSucceeded"
    ] remoteExecCall ["RPG_fnc_showNotice", allPlayers];
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
// Start the next story quest.
["lurpg_quest_stratis_firstmission", "active"] call RPG_fnc_setQuestStatus;
