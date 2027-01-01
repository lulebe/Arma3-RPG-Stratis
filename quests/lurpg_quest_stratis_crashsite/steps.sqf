// Take the flight recorder from the wreck, by force or by stealth, and bring it to the pilot.
params ["_questId", "_doneTasks"];

if !("recorder" in _doneTasks) then {
    [_questId, "recorder", "Recover the recorder", "Take the flight recorder from the wreck on the northern ridge.", RPG_quest_lurpg_quest_stratis_crashsite_main, "search"]
        call RPG_fnc_addQuestTask;
    [_questId, "main"] call RPG_fnc_waitForQuestSet;
    private _recorder = lurpg_quest_stratis_crashsite_recorder;
    [_questId, "recorder", _recorder] call RPG_fnc_updateQuestTask;

    [_recorder, "crash_recorder", "Take the flight recorder", {
        params ["_object", "_player", "_questId"];
        if (([_questId, "recorder"] call RPG_fnc_getQuestTaskState) isNotEqualTo "assigned") exitWith {};
        [_object, "crash_recorder"] call RPG_fnc_removeInteractionOption;
        deleteVehicle _object;
        [_questId, "recorder", "succeeded"] call RPG_fnc_setQuestTaskState;
    }, _questId, 0, 3] call RPG_fnc_addInteractionOption;

    [_questId, "recorder"] call RPG_fnc_waitForQuestTask;
};

if !("deliver" in _doneTasks) then {
    [_questId, "deliver", "Bring it to Hale", "Take the flight recorder to Lieutenant Hale.", lurpg_quest_stratis_crashsite_pilot, "talk"]
        call RPG_fnc_addQuestTask;

    [lurpg_quest_stratis_crashsite_pilot, _questId, "deliver", "I've got your recorder", [
        ["start", [
            ["That's her. You just saved a lot of people who will never know your name.", [_questId, "crashsitechat3.ogg"] call RPG_fnc_questAudio],
            ["Take my emergency cash. My extraction will be at night, and I don't think money helps me in the water.", [_questId, "crashsitechat4.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "deliver"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "deliver", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "deliver"] call RPG_fnc_waitForQuestTask;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
