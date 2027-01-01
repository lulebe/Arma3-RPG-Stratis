// Plant a charge on the jammer at Mike-26, then tell Victor.
params ["_questId", "_doneTasks"];

if !("jammer" in _doneTasks) then {
    [_questId, "jammer", "Blow up the jammer", "Get into Air Station Mike-26 and plant a charge on the jammer south of the radar.", RPG_quest_lurpg_quest_stratis_jammer_main, "destroy"]
        call RPG_fnc_addQuestTask;
    [_questId, "main"] call RPG_fnc_waitForQuestSet;
    private _terminal = lurpg_quest_stratis_jammer_terminal;
    [_questId, "jammer", _terminal] call RPG_fnc_updateQuestTask;

    [_terminal, "jammer_charge", "Plant the charge", {
        params ["_object", "_player", "_questId"];
        [_object, "jammer_charge"] call RPG_fnc_removeInteractionOption;
        [_questId, "jammer", "succeeded"] call RPG_fnc_setQuestTaskState;
        [
            "CHARGE PLANTED",
            "Get clear! It blows in 15 seconds.",
            "rpg\ui\images\skill_explosives_ca.paa"
        ] call RPG_fnc_showNoticeToAll;
    }, _questId, 0, 5] call RPG_fnc_addInteractionOption;

    [_questId, "jammer"] call RPG_fnc_waitForQuestTask;
    sleep 15;
    private _charge = "DemoCharge_Remote_Ammo_Scripted" createVehicle getPosATL _terminal;
    _charge setDamage 1;
    deleteVehicle _terminal;
};

if !("report" in _doneTasks) then {
    [_questId, "report", "Report to Victor", "Tell Victor the jammer is gone.", RPG_lu_npc_victor, "talk"]
        call RPG_fnc_addQuestTask;

    [RPG_lu_npc_victor, _questId, "report", "The jammer is history", [
        ["start", [
            ["I heard it! Radios came back on so loud I nearly dropped mine. Good work. Here's your cut.", [_questId, "jammerchat3.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "report"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "report", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "report"] call RPG_fnc_waitForQuestTask;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
