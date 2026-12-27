// Runs on the server when the quest starts, and again when a mission start restores the running
// quest. It is stopped when the quest ends. Replace "replace_me" with your quest ID.
//   _doneTasks : IDs of the tasks that are already finished; [] when the quest just started.
// Wrap every step in a check, so that a restored quest continues at the first unfinished one.
params ["_questId", "_doneTasks"];

// STEP 1: reach the village. The trigger in the bootstrap layer spawns the "main" layer.
if !("reach" in _doneTasks) then {
    [_questId, "reach", "Reach the village", "Drive to the village.", RPG_quest_replace_me_area, "move"]
        call RPG_fnc_addQuestTask;
    [_questId, "main"] call RPG_fnc_waitForQuestSet;
    [_questId, "reach", "succeeded"] call RPG_fnc_setQuestTaskState;
};

// STEP 2: talk to the contact, an NPC in the "main" layer with this Eden variable name.
if !("contact" in _doneTasks) then {
    [_questId, "contact", "Talk to the contact", "Find the contact.", RPG_quest_replace_me_contact, "meet"]
        call RPG_fnc_addQuestTask;

    // Each node: [id, lines, answers, code]. Each answer: [label, next node]; "" ends the talk.
    [RPG_quest_replace_me_contact, _questId, "talk", "Are you the contact?", [
        ["start", "Who sent you?", [
            ["The resistance.", "friend"],
            ["Nobody. Goodbye.", ""]
        ]],
        ["friend", ["Finally.", "Watch out, they followed you!"], [], {
            params ["_npc", "_player", "_args"];
            [_npc, "replace_me", "talk"] call RPG_fnc_removeQuestDialogueTopic;
            ["replace_me", "contact", "succeeded"] call RPG_fnc_setQuestTaskState;
        }]
    ]] call RPG_fnc_addQuestDialogueTopic;

    [_questId, "contact"] call RPG_fnc_waitForQuestTask;
};

// STEP 3: defeat the attackers. This layer has "trigger": "manual" in quest.json.
if !("defend" in _doneTasks) then {
    [_questId, "reinforcements"] call RPG_fnc_spawnQuestSet;
    [_questId, "defend", "Defend the contact", "Defeat the attackers.", RPG_quest_replace_me_contact, "defend"]
        call RPG_fnc_addQuestTask;
    // RPG_quest_replace_me_attackers is the Eden variable name of the group in that layer.
    waitUntil { sleep 2; (units RPG_quest_replace_me_attackers) findIf {alive _x} < 0 };
    [_questId, "defend", "succeeded"] call RPG_fnc_setQuestTaskState;
};

[_questId, "completed"] call RPG_fnc_setQuestStatus;
