// Client: shows the synced task records as Arma tasks (logbook, map marker, notifications).
// Only changed tasks are touched, because a snapshot arrives with every campaign change.
params [["_silent", false]];

if (!hasInterface || {isNull player}) exitWith {};
if (isNil "RPG_clientTaskObjects") then {
    RPG_clientTaskObjects = createHashMap; // task ID -> [task, record shown last]
};

// Tasks that exist when the player joins or loads are not news.
if !(missionNamespace getVariable ["RPG_clientStateReceived", false]) then {_silent = true};
private _notify = {
    params ["_soundClass", "_heading", "_state", "_title"];
    if (!_silent) then {
        ([_state] call RPG_fnc_getQuestStateStyle) params ["_icon", "_color"];
        [_heading, _title, _icon, _color, _soundClass] call RPG_fnc_showNotice;
    };
};
private _hasChanged = false;
private _openTasks = [];

{
    if !(_x in RPG_clientTaskRecords) then {
        private _task = (RPG_clientTaskObjects get _x) select 0;
        if (!isNull _task) then {player removeSimpleTask _task};
        RPG_clientTaskObjects deleteAt _x;
        _hasChanged = true;
    };
} forEach (keys RPG_clientTaskObjects);

{
    private _taskId = _x;
    private _record = RPG_clientTaskRecords get _taskId;
    _record params ["_title", "_description", "_state", "_destination", "", "", ["_type", "default"]];
    (RPG_clientTaskObjects getOrDefault [_taskId, [taskNull, []]]) params ["_task", "_shown"];

    if (isNull _task || {_shown isNotEqualTo _record}) then {
        _hasChanged = true;
        private _hasDestination = count _destination >= 2;
        // A destination cannot be taken away from an Arma task, so that needs a new one.
        if (!isNull _task && {!_hasDestination} && {(_shown select 3) isNotEqualTo []}) then {
            player removeSimpleTask _task;
            _task = taskNull;
        };
        private _isNew = isNull _task;
        if (_isNew) then {_task = player createSimpleTask [_taskId]};

        _task setSimpleTaskDescription [_description, _title, _title];
        _task setSimpleTaskType _type;
        if (_hasDestination) then {_task setSimpleTaskDestination _destination};

        private _shownState = _shown param [2, ""];
        if (_isNew || {_state isNotEqualTo _shownState}) then {
            // "CREATED" is an open task; the player's current one becomes "ASSIGNED" below.
            _task setTaskState (if (_state isEqualTo "assigned") then {"CREATED"} else {toUpper _state});
        };
        if (_state isNotEqualTo _shownState) then {
            switch (_state) do {
                case "assigned": {["TaskAssigned", "NEW OBJECTIVE", _state, _title] call _notify};
                case "succeeded": {["TaskSucceeded", "OBJECTIVE DONE", _state, _title] call _notify};
                case "failed": {["TaskFailed", "OBJECTIVE FAILED", _state, _title] call _notify};
                case "canceled": {["TaskCanceled", "OBJECTIVE CANCELED", _state, _title] call _notify};
            };
        } else {
            if (_state isEqualTo "assigned") then {
                ["TaskUpdated", "OBJECTIVE UPDATED", _state, _title] call _notify;
            };
        };
        RPG_clientTaskObjects set [_taskId, [_task, _record]];
        if (_state isEqualTo "assigned") then {_openTasks = [_task] + _openTasks};
    } else {
        if (_state isEqualTo "assigned") then {_openTasks pushBack _task};
    };
} forEach (keys RPG_clientTaskRecords);

// Keep the task the player follows. When it is done, follow an open one, new tasks first.
private _currentTask = currentTask player;
if (
    _hasChanged &&
    {_openTasks isNotEqualTo []} &&
    {isNull _currentTask || {taskCompleted _currentTask}}
) then {
    player setCurrentTask (_openTasks select 0);
};
