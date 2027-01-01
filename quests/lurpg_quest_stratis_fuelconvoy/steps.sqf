// Stop both fuel trucks of the convoy, then tell Carlo.
params ["_questId", "_doneTasks"];

if !("trucks" in _doneTasks) then {
    [_questId, "convoy"] call RPG_fnc_spawnQuestSet;
    [_questId, "trucks", "Destroy the fuel trucks", "A CSAT fuel convoy drives a loop through the east of the island. The map shows where it was last seen.", [], "destroy"]
        call RPG_fnc_addQuestTask;

    private _marker = "lurpg_quest_stratis_fuelconvoy_sighting";
    _marker setMarkerType "o_motor_inf";
    _marker setMarkerColor "ColorOPFOR";
    _marker setMarkerText "Fuel convoy";

    private _trucks = [lurpg_quest_stratis_fuelconvoy_truck1, lurpg_quest_stratis_fuelconvoy_truck2];
    private _nextSighting = 0;
    waitUntil {
        sleep 3;
        private _moving = _trucks select {alive _x && {canMove _x} && {(crew _x) findIf {alive _x} >= 0}};
        if (time >= _nextSighting && {_moving isNotEqualTo []}) then {
            _marker setMarkerPos getPos (_moving select 0);
            _nextSighting = time + 30;
        };
        _moving isEqualTo []
    };
    deleteMarker _marker;
    [_questId, "trucks", "succeeded"] call RPG_fnc_setQuestTaskState;
};

if !("report" in _doneTasks) then {
    [_questId, "report", "Tell Carlo", "Tell Carlo that the fuel trucks are gone.", RPG_lu_npc_Carlo, "talk"]
        call RPG_fnc_addQuestTask;

    [RPG_lu_npc_Carlo, _questId, "report", "About those fuel trucks", [
        ["start", [
            ["Ha! I saw the smoke from my field. Let them walk for a change. Here, that's from all of us.", [_questId, "fuelconvoychat4.ogg"] call RPG_fnc_questAudio]
        ], [], {
            params ["_npc", "", "_questId"];
            [_npc, _questId, "report"] call RPG_fnc_removeQuestDialogueTopic;
            [_questId, "report", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ], _questId] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "report"] call RPG_fnc_waitForQuestTask;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
