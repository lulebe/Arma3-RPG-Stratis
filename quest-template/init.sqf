// Runs on the server at every mission start, whatever the quest's status, and always before steps.sqf.
// Use it to offer the quest. What happens while the quest runs belongs in steps.sqf.
params ["_questId"];

// Only while nobody has accepted, declined or finished the quest.
if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

// Alternative: wait for another quest first, then reveal the giver. Waiting is only possible in a spawn:
// [_questId] spawn {
//     params ["_questId"];
//     waitUntil { sleep 5; (["other_quest"] call RPG_fnc_getQuestStatus) isEqualTo "completed" };
//     ...
// };

// Replace the class name and position.
private _giver = createAgent ["C_man_1", [0, 0, 0], [], 0, "NONE"];
_giver setDir 0;
_giver disableAI "MOVE";
[_giver, [_questId]] call RPG_fnc_registerQuestGiver;
