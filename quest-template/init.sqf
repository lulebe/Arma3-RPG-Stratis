// Runs on the server at mission start, after saved quests were restored.
// _this select 0 is the quest ID. The script runs in a scheduled thread.
params ["_questId"];

// Skip creating the entry point if the quest was already accepted or finished.
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "available") exitWith {};

// Replace the class name and position. The NPC offers only the quest IDs passed here.
private _giver = createAgent ["C_man_1", [0, 0, 0], [], 0, "NONE"];
_giver setDir 0;
_giver disableAI "MOVE";
[_giver, [_questId]] call RPG_fnc_registerQuestGiver;

// Alternative: wait for another quest first, then reveal the giver.
// waitUntil { sleep 5; (RPG_questStates getOrDefault ["other_quest", ""]) isEqualTo "completed" };

// Quest-specific dialogue is also visible through the sphere. Use the wrapper
// for in-progress updates or final dialogue; the condition controls when it appears.
// [_giver, _questId, "report_contact", "Report the contact", {
//     params ["_npc", "_player", "_args"];
//     [_npc, "The contact is safe."] call RPG_fnc_dialogueSay;
// }, [], {
//     params ["", "", ""];
//     (RPG_questStates getOrDefault [_questId, "available"]) isEqualTo "active"
// }] call RPG_fnc_addQuestDialogueTopic;

// Something to read (the handler gets the args you pass):
// [_document, "read", "Read document", {
//     params ["_object", "_player", "_args"];
//     // ...
// }, [_questId]] call RPG_fnc_addInteractionOption;
