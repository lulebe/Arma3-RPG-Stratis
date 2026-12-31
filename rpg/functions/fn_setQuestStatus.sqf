// Server: the one function to change a quest's status. Returns [success, message].
//   [_questId, "completed"] call RPG_fnc_setQuestStatus
//   _status : "active"    starts an available quest (checks prerequisites, spawns start layers)
//             "completed" ends an active quest with its rewards
//             "failed"    ends an active quest without rewards
//             "canceled"  ends an available or active quest without rewards or failure
//   _player : optional, the player who caused a start.
// completed, failed and canceled are final. See "Quest status" in docs\quest-authoring.md.
params [["_questId", ""], ["_status", ""], ["_player", objNull]];

if (!isServer) exitWith {[false, "The quest status can only be changed on the server."]};

// init.sqf, a trigger or a restored quest can ask for a start while the mission is still starting.
if (_status isEqualTo "active" && {isNil "RPG_questsReady"}) exitWith {
    [_questId, _status, _player] spawn {
        waitUntil {sleep 0.1; !isNil "RPG_questsReady"};
        _this call RPG_fnc_setQuestStatus;
    };
    [true, "The quest starts as soon as the mission start is finished."]
};

private _result = switch (_status) do {
    case "active": {[_questId, _player] call RPG_fnc_startQuest};
    case "completed": {[_questId] call RPG_fnc_completeQuest};
    case "failed": {[_questId] call RPG_fnc_failQuest};
    case "canceled": {
        if (([_questId] call RPG_fnc_getQuestStatus) isEqualTo "available") then {
            [_questId, _player] call RPG_fnc_cancelQuestOffer
        } else {
            [_questId, _player, true] call RPG_fnc_cancelActiveQuest
        }
    };
    default {[false, format ["'%1' is not a status that can be set.", _status]]};
};
if !(_result select 0) then {
    diag_log format ["[RPG] Quest '%1' was not set to '%2': %3", _questId, _status, _result select 1];
};
_result
