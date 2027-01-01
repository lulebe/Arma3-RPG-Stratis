// Clear Nikos's workshop, start the generator and tell him.
params ["_questId", "_doneTasks"];

private _owner = lurpg_quest_stratis_factory_owner;

if !("clear" in _doneTasks) then {
    [_questId, "clear", "Clear the workshop", "Kill the soldiers at Nikos's workshop at Kill Farm.", RPG_quest_lurpg_quest_stratis_factory_main, "attack"]
        call RPG_fnc_addQuestTask;
    // True at once if the players cleared the yard before meeting Nikos.
    waitUntil { sleep 2; [_questId, "main"] call RPG_fnc_isQuestSetCleared };
    [_questId, "clear", "succeeded"] call RPG_fnc_setQuestTaskState;
};

if !("generator" in _doneTasks) then {
    [_questId, "generator", "Start the generator", "Get the generator in the workshop yard running.", RPG_quest_lurpg_quest_stratis_factory_main, "use"]
        call RPG_fnc_addQuestTask;
    [_questId, "main"] call RPG_fnc_waitForQuestSet;
    private _generator = lurpg_quest_stratis_factory_generator;
    [_questId, "generator", _generator] call RPG_fnc_updateQuestTask;

    [_generator, "factory_generator", "Start the generator", {
        params ["_object", "_player", "_questId"];
        [_object, "factory_generator"] call RPG_fnc_removeInteractionOption;
        [_questId, "generator", "succeeded"] call RPG_fnc_setQuestTaskState;
    }, _questId, 0, 6] call RPG_fnc_addInteractionOption;

    [_questId, "generator"] call RPG_fnc_waitForQuestTask;
};

if !("report" in _doneTasks) then {
    [_questId, "report", "Tell Nikos", "Tell Nikos Ferrou that his workshop is his again.", _owner, "talk"]
        call RPG_fnc_addQuestTask;

    [_owner, _questId, "report", "Your workshop is yours again", [
        ["start", [
            ["The generator, I can hear her from here! You have no idea what this means.", [_questId, "factorychat4.ogg"] call RPG_fnc_questAudio],
            ["Take this. And whenever you need something with wheels or wings, come to me. Friends get what others can't.", [_questId, "factorychat5.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "report"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "report", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "report"] call RPG_fnc_waitForQuestTask;
};

[_owner, ["vehicle_drone", "gear_backpack"], "Ferrou Workshop"] call RPG_fnc_registerMerchant;
[_questId, "completed"] call RPG_fnc_setQuestStatus;
