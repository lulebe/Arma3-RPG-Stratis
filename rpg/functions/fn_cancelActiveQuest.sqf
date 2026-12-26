// Server: cancels an active quest if that quest definition allows Hub cancellation.
params [["_questId", ""], ["_player", objNull]];

if (!isServer || {_questId isEqualTo ""}) exitWith {[false, "A quest ID is required."]};
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, "The quest is not active."]
};

private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
if (_definitionIndex < 0) exitWith {[false, "The quest definition is unavailable."]};

private _definition = RPG_questDefinitions select _definitionIndex;
if (!(_definition param [12, false])) exitWith {
    [false, "This quest cannot be canceled from the Campaign Hub."]
};

if ((_questId find "civilian_") isEqualTo 0) then {
    private _civilians = (allUnits + (entities "CAManBase") + agents) select {
        (_x getVariable ["RPG_civilianQuestActiveId", ""]) isEqualTo _questId
    };
    if (_civilians isNotEqualTo []) exitWith {
        private _giver = _civilians select 0;
        [_giver, _questId, "canceled from Campaign Hub"] call RPG_fnc_cancelCivilianQuest;
    };
};

[_questId] call RPG_fnc_cleanupQuest;
RPG_questCheckpoints deleteAt _questId;
RPG_questParticipants set [_questId, []];
RPG_completedQuestIds deleteAt _questId;
if ((_questId find "civilian_") isEqualTo 0) then {
    RPG_questStates deleteAt _questId;
} else {
    RPG_questStates set [_questId, "canceled"];
};

private _taskIdPrefix = format ["task:%1", _questId];
{
    if ((_x find _taskIdPrefix) isEqualTo 0) then {
        RPG_taskRecords deleteAt _x;
    };
} forEach (keys RPG_taskRecords);

if ((_questId find "civilian_") isEqualTo 0) then {
    private _runtimeDefinitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
    if (_runtimeDefinitionIndex >= 0) then {
        RPG_questDefinitions deleteAt _runtimeDefinitionIndex;
    };
};

[] call RPG_fnc_markCampaignDirty;
[true, "The quest was canceled."]
