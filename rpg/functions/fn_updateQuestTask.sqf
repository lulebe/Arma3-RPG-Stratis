// Server: moves the map marker of a quest task and optionally changes its text.
//   [_questId, "find", _newDestination, "New description", "New title"] call RPG_fnc_updateQuestTask
//   _destination : see RPG_fnc_addQuestTask; nil keeps the marker, [] removes it.
//   _description, _title : optional, "" keeps the text.
params [["_questId", ""], ["_taskId", ""], ["_destination", false], ["_description", ""], ["_title", ""]];

if (!isServer) exitWith {[false, "Tasks can only be changed by the server."]};
private _key = format ["task:%1:%2", _questId, _taskId];
private _record = RPG_taskRecords getOrDefault [_key, []];
if (_record isEqualTo []) exitWith {
    diag_log format ["[RPG] Cannot update unknown task '%1' of quest '%2'.", _taskId, _questId];
    [false, "The task does not exist."]
};

_record params ["_oldTitle", "_oldDescription", "_state", "_oldDestination", "_scope", "_ownerId", ["_type", "default"]];
if (_title isEqualTo "") then {_title = _oldTitle};
if (_description isEqualTo "") then {_description = _oldDescription};
_destination = if (_destination isEqualType false) then {
    _oldDestination
} else {
    [_destination] call RPG_fnc_getTaskDestination
};

[_key, _title, _description, _state, _destination, _scope, _ownerId, _type] call RPG_fnc_setTask
