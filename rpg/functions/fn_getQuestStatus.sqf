// Server: returns "available", "active", "completed", "failed" or "canceled".
//   [_questId] call RPG_fnc_getQuestStatus
params [["_questId", ""]];

RPG_questStates getOrDefault [_questId, "available"]
