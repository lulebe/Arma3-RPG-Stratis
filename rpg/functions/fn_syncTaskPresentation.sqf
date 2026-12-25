if (!hasInterface) exitWith {};
if (isNull player) exitWith {};
if (isNil "RPG_clientTaskObjects") then {
    RPG_clientTaskObjects = createHashMap;
};

{
    private _record = RPG_clientTaskRecords getOrDefault [_x, []];
    if (
        !(_x in (keys RPG_clientTaskRecords)) ||
        {(_record param [2, ""]) isNotEqualTo "assigned"}
    ) then {
        private _task = RPG_clientTaskObjects get _x;
        if (!isNull _task) then {
            player removeSimpleTask _task;
        };
        RPG_clientTaskObjects deleteAt _x;
    };
} forEach (keys RPG_clientTaskObjects);

{
    private _taskId = _x;
    private _record = RPG_clientTaskRecords get _taskId;
    if ((_record param [2, ""]) isEqualTo "assigned") then {
        _record params ["_title", "_description", "_state", "_destination"];
        private _task = RPG_clientTaskObjects getOrDefault [_taskId, taskNull];

        if (isNull _task) then {
            _task = player createSimpleTask [_taskId];
            RPG_clientTaskObjects set [_taskId, _task];
        };

        _task setSimpleTaskDescription [_description, _title, _title];
        if (_destination isEqualType [] && {count _destination >= 2}) then {
            _task setSimpleTaskDestination _destination;
        };
        _task setTaskState (toUpper _state);
    };
} forEach (keys RPG_clientTaskRecords);
