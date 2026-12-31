// Server: makes an NPC a skill teacher. Adds a "Learn a skill" dialogue topic that
// uses the standard skill-learning path (RPG_fnc_dialogueSkillTraining).
//   [_teacher, ["driving", "stamina"]] call RPG_fnc_registerSkillTeacher
// Registering again replaces the skills; an empty list removes the topic.
params [["_teacher", objNull], ["_skillIds", []]];

if (!isServer) exitWith {
    [false, "Skill teachers can only be registered by the server."]
};
if (isNull _teacher || {!(_teacher isKindOf "Man")} || {isPlayer _teacher}) exitWith {
    diag_log "[RPG] Rejected skill teacher registration for a null, non-unit, or player object.";
    [false, "A skill teacher must be a non-player unit."]
};

// Eden init fields run before initServer.sqf has loaded the config.
if (isNil "RPG_questStatesLoaded") exitWith {
    [_teacher, _skillIds] spawn {
        params ["_teacher", "_skillIds"];
        private _deadline = diag_tickTime + 30;
        waitUntil {
            sleep 0.1;
            isNull _teacher ||
            {!isNil "RPG_questStatesLoaded"} ||
            {diag_tickTime >= _deadline}
        };
        if (isNull _teacher) exitWith {};
        if (isNil "RPG_questStatesLoaded") exitWith {
            diag_log "[RPG] Skill teacher registration timed out waiting for skill definitions.";
        };
        [_teacher, _skillIds] call RPG_fnc_registerSkillTeacher;
    };
    [true, "Skill teacher registration deferred until skill definitions load."]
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
        "I want to learn a skill",
        {
            params ["_npc", "_player", "_skillIds"];
            [_npc, _player, _skillIds] call RPG_fnc_dialogueSkillTraining;
        },
        _uniqueSkillIds
    ] call RPG_fnc_addDialogueTopic;
};
[_teacher] call RPG_fnc_updateNpcMarker;

[true, count _uniqueSkillIds]
