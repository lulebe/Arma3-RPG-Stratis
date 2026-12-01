// Server: makes an NPC a skill teacher. Adds a "Learn a skill" dialogue topic that
// uses the standard skill-learning path (RPG_fnc_dialogueSkillTraining).
//   [_teacher, ["driving", "stamina"]] call RPG_fnc_registerSkillTeacher
// Registering again replaces the skills; an empty list removes the topic.
params [
    ["_teacher", objNull, [objNull]],
    ["_skillIds", [], [[]]]
];

if (!isServer) exitWith {
    [false, "Skill teachers can only be registered by the server."]
};
if (isNull _teacher || {!(_teacher isKindOf "Man")} || {isPlayer _teacher}) exitWith {
    diag_log "[RPG] Rejected skill teacher registration for a null, non-unit, or player object.";
    [false, "A skill teacher must be a non-player unit."]
};

if (isNil "RPG_skillDefinitions") exitWith {
    diag_log "[RPG] Rejected skill teacher registration before skill definitions were loaded.";
    [false, "Skill definitions are not loaded yet."]
};

private _invalidSkillIndex = _skillIds findIf {
    private _requestedSkill = _x;
    !(_requestedSkill isEqualType "") ||
    {
        (RPG_skillDefinitions findIf {
            (_x select 0) isEqualTo _requestedSkill
        }) < 0
    }
};
if (_invalidSkillIndex >= 0) exitWith {
    diag_log format [
        "[RPG] Rejected skill teacher registration with unknown skill '%1'.",
        _skillIds select _invalidSkillIndex
    ];
    [false, format ["Unknown skill '%1'.", _skillIds select _invalidSkillIndex]]
};

private _uniqueSkillIds = _skillIds arrayIntersect _skillIds;
if (_uniqueSkillIds isEqualTo []) then {
    [_teacher, "train"] call RPG_fnc_removeDialogueTopic;
} else {
    [
        _teacher,
        "train",
        "I want to learn a skill.",
        {
            params ["_npc", "_player", "_skillIds"];
            [_npc, _player, _skillIds] call RPG_fnc_dialogueSkillTraining;
        },
        _uniqueSkillIds
    ] call RPG_fnc_addDialogueTopic;
};

[true, count _uniqueSkillIds]
