// Take the building supplies from the marked spot and bring them to Giorgos.
params ["_questId", "_doneTasks"];

private _operator = lurpg_quest_stratis_radiotower_operator;

if !("supplies" in _doneTasks) then {
    private _supplies = createVehicle ["Land_PlasticCase_01_medium_F", getMarkerPos "lurpg_quest_stratis_radiotower_supplies", [], 0, "CAN_COLLIDE"];
    _supplies allowDamage false;

    [_questId, "supplies", "Get the building supplies", "Take the supply case at the marked spot. Watch out for enemies.", _supplies, "search"]
        call RPG_fnc_addQuestTask;

    [_operator, _questId, "reminder", "About your supplies", [
        ["start", [
            ["Any luck with those supplies? All this dead air is killing me.", [_questId, "radiotowerchat3.ogg"] call RPG_fnc_questAudio, 3.9]
        ]]
    ]] call RPG_fnc_addQuestDialogueTopic;

    [_supplies, "radiotower_supplies", "Take the building supplies", {
        params ["_object", "_player", "_questId"];
        // The case stays behind when the players cancel the quest in the Campaign Hub.
        if (([_questId, "supplies"] call RPG_fnc_getQuestTaskState) isNotEqualTo "assigned") exitWith {};
        [_questId, "supplies", "succeeded"] call RPG_fnc_setQuestTaskState;
        [_object, "radiotower_supplies"] call RPG_fnc_removeInteractionOption;
        deleteVehicle _object;
    }, _questId, 0, 2] call RPG_fnc_addInteractionOption;

    [_questId, "supplies"] call RPG_fnc_waitForQuestTask;
    [_operator, _questId, "reminder"] call RPG_fnc_removeQuestDialogueTopic;
};

if !("deliver" in _doneTasks) then {
    [_questId, "deliver", "Bring the supplies to Giorgos", "Take the building supplies to the radio station.", _operator, "talk"]
        call RPG_fnc_addQuestTask;

    [_operator, _questId, "deliver", "I've got your supplies", [
        ["start", [
            ["Look at that, everything I need. You actually pulled it off. Leave the rest to me, we're going back on the air! Tonight all of Stratis hears that somebody is fighting back. Here, you've earned this.", [_questId, "radiotowerchat4.ogg"] call RPG_fnc_questAudio, 12.1]
        ], [], {
            params ["_npc"];
            [_npc, "lurpg_quest_stratis_radiotower", "deliver"] call RPG_fnc_removeQuestDialogueTopic;
            ["lurpg_quest_stratis_radiotower", "deliver", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ]] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "deliver"] call RPG_fnc_waitForQuestTask;
};

// Giorgos rebuilds the tower.
lurpg_quest_stratis_radiotower_tower setDamage 0;
lurpg_quest_stratis_radiotower_tower allowDamage false;
[_questId, "completed"] call RPG_fnc_setQuestStatus;
