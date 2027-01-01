// Server, scheduled: one pass over all world layers (spawn sets with "world": true). They exist
// whatever the status of their quest: the layer spawns when its Eden trigger is active, a cleared
// one is remembered, and it is removed again when the trigger is inactive and all players have
// left. Called by the loop in RPG_fnc_initQuestSystem.
private _players = allPlayers select {alive _x};
if (!isServer || {_players isEqualTo []}) exitWith {};

{
    private _definition = _x;
    private _questId = _definition select 0;
    private _worldSets = (_definition select 8) select {(_x param [3, []]) isNotEqualTo []};
    if (_worldSets isEqualTo []) then {continue};

    {
        _x params ["_spawnSetId", "", "", "_worldTrigger"];
        _worldTrigger params ["_position", "_area", "_activation", "_condition", "_timeout"];
        private _stateKey = format ["%1:%2", _questId, _spawnSetId];
        private _status = [_questId] call RPG_fnc_getQuestStatus;
        private _isSpawned = _stateKey in RPG_runtimeQuestAssets;
        if (!_isSpawned && {_status isEqualTo "completed"}) then {continue};

        // The Eden trigger itself exists only while the quest runs, so this is a copy of it. The
        // build made it repeatable; its activation code belongs to the quest and is left out.
        private _trigger = RPG_worldTriggers getOrDefault [_stateKey, objNull];
        if (isNull _trigger) then {
            _trigger = createTrigger ["EmptyDetector", _position, false];
            _trigger setPosATL _position;
            _trigger setTriggerArea _area;
            _trigger setTriggerActivation _activation;
            _trigger setTriggerTimeout _timeout;
            _trigger setTriggerStatements [_condition, "", ""];
            RPG_worldTriggers set [_stateKey, _trigger];
        };

        if (
            _isSpawned &&
            {(RPG_questSpawnSetStates getOrDefault [_stateKey, ""]) isNotEqualTo "cleared"} &&
            {[_questId, _spawnSetId] call RPG_fnc_isQuestSetCleared}
        ) then {
            RPG_questSpawnSetStates set [_stateKey, "cleared"];
            diag_log format ["[RPG] World layer '%1' was cleared; its quest is %2.", _stateKey, _status];
            [] call RPG_fnc_markCampaignDirty;
        };
        private _isCleared = (RPG_questSpawnSetStates getOrDefault [_stateKey, ""]) isEqualTo "cleared";

        if (!_isSpawned) then {
            // An active quest can need other things in a cleared layer, so it still gets those.
            if (triggerActivated _trigger && {!_isCleared || {_status isEqualTo "active"}}) then {
                [_questId, _spawnSetId] call RPG_fnc_spawnQuestSet;
            };
        } else {
            // Scripts of an active quest may use anything in the layer, so it stays until the end.
            // The margin keeps enemies from vanishing in front of a player who steps out of the area.
            _area params ["_halfWidth", "_halfLength", "_angle", "_isRectangle"];
            private _keepArea = [
                _position,
                _halfWidth + RPG_worldDespawnMargin,
                _halfLength + RPG_worldDespawnMargin,
                _angle,
                _isRectangle
            ];
            private _enemies = RPG_questSetEnemies getOrDefault [_stateKey, []];
            if (
                _status isNotEqualTo "active" &&
                {!triggerActivated _trigger} &&
                {(_players findIf {_x inArea _keepArea}) < 0} &&
                {
                    // Enemies that chased a player away from their post.
                    (_enemies findIf {
                        private _enemy = _x;
                        alive _enemy && {(_players findIf {(_x distance2D _enemy) < RPG_worldDespawnMargin}) >= 0}
                    }) < 0
                }
            ) then {
                [_questId, _spawnSetId] call RPG_fnc_removeWorldSet;
            };
        };
    } forEach _worldSets;

    // "simpleKillQuest": the quest starts by itself when a trigger of its world layers is active, and
    // completes once all of them are cleared, also from outside the area. startQuest refuses while
    // prerequisites are missing; a cleared quest then completes as soon as they are met.
    if !(_definition param [14, false]) then {continue};
    private _status = [_questId] call RPG_fnc_getQuestStatus;
    if !(_status in ["available", "active"]) then {continue};

    private _isDone = (_worldSets findIf {!([_questId, _x select 0] call RPG_fnc_isQuestSetCleared)}) < 0;
    if (_status isEqualTo "available") then {
        private _isEntered = (_worldSets findIf {
            triggerActivated (RPG_worldTriggers get (format ["%1:%2", _questId, _x select 0]))
        }) >= 0;
        if (_isDone || _isEntered) then {
            [_questId] call RPG_fnc_startQuest;
            _status = [_questId] call RPG_fnc_getQuestStatus;
        };
    };
    if (_status isNotEqualTo "active") then {continue};

    // Without steps.sqf nothing else shows the players an objective.
    if (
        (_definition param [13, ""]) isEqualTo "" &&
        {([_questId, "clear"] call RPG_fnc_getQuestTaskState) isEqualTo ""}
    ) then {
        [
            format ["task:%1:clear", _questId],
            _definition select 1,
            _definition param [10, ""],
            ["assigned", "succeeded"] select _isDone,
            ((_worldSets select 0) select 3) select 0,
            "campaign",
            "",
            "attack"
        ] call RPG_fnc_setTask;
    };
    if (_isDone) then {[_questId, "completed"] call RPG_fnc_setQuestStatus};
} forEach +RPG_questDefinitions;
