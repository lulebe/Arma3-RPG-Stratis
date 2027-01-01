// Stop the money convoy, take the strongbox and tell Nikos.
params ["_questId", "_doneTasks"];

if !("box" in _doneTasks) then {
    [_questId, "convoy"] call RPG_fnc_spawnQuestSet;

    private _marker = "lurpg_quest_stratis_paymaster_sighting";
    _marker setMarkerType "o_motor_inf";
    _marker setMarkerColor "ColorOPFOR";
    _marker setMarkerText "Money convoy";

    private _truck = lurpg_quest_stratis_paymaster_paytruck;
    private _vehicles = [lurpg_quest_stratis_paymaster_lead, _truck, lurpg_quest_stratis_paymaster_rear];

    if !("stop" in _doneTasks) then {
        [_questId, "stop", "Stop the money convoy", "Kill the crews of the convoy. The map shows where it was last seen.", [], "attack"]
            call RPG_fnc_addQuestTask;
        private _nextSighting = 0;
        waitUntil {
            sleep 3;
            private _manned = _vehicles select {alive _x && {(crew _x) findIf {alive _x} >= 0}};
            if (time >= _nextSighting && {_manned isNotEqualTo []}) then {
                _marker setMarkerPos getPos (_manned select 0);
                _nextSighting = time + 30;
            };
            _manned isEqualTo []
        };
        [_questId, "stop", "succeeded"] call RPG_fnc_setQuestTaskState;
    };

    [_questId, "box", "Take the strongbox", "The money is in the covered truck.", _truck, "search"]
        call RPG_fnc_addQuestTask;
    _marker setMarkerPos getPos _truck;

    [_truck, "paymaster_box", "Take the strongbox", {
        params ["_object", "_player", "_questId"];
        // After a restart the convoy is back with its crews.
        if ((crew _object) findIf {alive _x && {!isPlayer _x}} >= 0) exitWith {};
        if (([_questId, "box"] call RPG_fnc_getQuestTaskState) isNotEqualTo "assigned") exitWith {};
        [_object, "paymaster_box"] call RPG_fnc_removeInteractionOption;
        [_questId, "box", "succeeded"] call RPG_fnc_setQuestTaskState;
    }, _questId, 6, 4] call RPG_fnc_addInteractionOption;

    [_questId, "box"] call RPG_fnc_waitForQuestTask;
    deleteMarker _marker;
};

if !("report" in _doneTasks) then {
    [_questId, "report", "Tell Nikos", "Tell Nikos Ferrou that the tax man is out of business.", lurpg_quest_stratis_factory_owner, "talk"]
        call RPG_fnc_addQuestTask;

    [lurpg_quest_stratis_factory_owner, _questId, "report", "I've got the strongbox", [
        ["start", [
            ["Look at all that. Half the island paid into this box. You keep a good share, the rest goes back where it came from.", [_questId, "paymasterchat3.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "report"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "report", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "report"] call RPG_fnc_waitForQuestTask;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
