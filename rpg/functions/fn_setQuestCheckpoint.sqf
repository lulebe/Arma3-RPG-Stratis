params [
    ["_questId", "", [""]],
    ["_stageId", "", [""]],
    ["_data", [], [[]]]
];

if (!isServer) exitWith {[false, "Quest checkpoints can only be written by the server."]};
if (_questId isEqualTo "" || {_stageId isEqualTo ""}) exitWith {
    [false, "A quest id and stage id are required."]
};
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, format ["Quest '%1' is not active.", _questId]]
};

RPG_questCheckpoints set [_questId, [_stageId, _data]];
[_questId] call RPG_fnc_markCampaignDirty;
[true, _stageId]
