// Server, scheduled: sets up "Escort to Safety". Someone hides near the giver and follows the player who talks
// to him, on foot or as a passenger. Armed men may attack on the way. Returns "" or the voice line ID of a failure.
params ["_giver", "_questId"];

RPG_civilianEscortDistance params ["_minimumDistance", "_maximumDistance"];
private _spot = [_giver, 150, 35] call RPG_fnc_findCivilianQuestPosition;
private _goal = [_giver, _maximumDistance, _minimumDistance] call RPG_fnc_findCivilianQuestPosition;
if (_spot isEqualTo [] || {_goal isEqualTo []}) exitWith {"fail_location"};

// A normal unit, because agents are not reliable in vehicles.
private _group = createGroup [civilian, true];
private _person = _group createUnit ["C_man_1", _spot select 0, [], 0, "CAN_COLLIDE"];
(selectRandom RPG_civilianUniforms) params ["_uniform"];
private _name = selectRandom RPG_civilianNames;
_person forceAddUniform _uniform;
_person setVariable ["RPG_dialogueName", _name, true];
_person setDir (_spot select 1);
_person setUnitPos "UP";
_person allowFleeing 0;
{_person disableAI _x} forEach ["TARGET", "AUTOTARGET", "AUTOCOMBAT", "SUPPRESSION", "COVER", "FSM"];
_group setBehaviour "CARELESS";
_group setSpeedMode "FULL";
((RPG_runtimeQuestAssets get format ["%1:runtime", _questId]) select 0) pushBack _person;

// RPG_escortLeader is the player he follows, or objNull while he waits.
[
    _person,
    _questId,
    "follow",
    "Come with me.",
    {
        params ["_person", "_player"];
        [_person, "escort_follow"] call RPG_fnc_civilianSay;
        [_player] call RPG_fnc_endDialogue;
        _person setVariable ["RPG_escortLeader", _player];
    },
    [],
    {
        params ["_person", "_player"];
        (_person getVariable ["RPG_escortLeader", objNull]) isNotEqualTo _player
    }
] call RPG_fnc_addQuestDialogueTopic;
[
    _person,
    _questId,
    "wait",
    "Wait here.",
    {
        params ["_person", "_player"];
        [_person, "escort_wait"] call RPG_fnc_civilianSay;
        [_player] call RPG_fnc_endDialogue;
        _person setVariable ["RPG_escortLeader", objNull];
    },
    [],
    {
        params ["_person"];
        !isNull (_person getVariable ["RPG_escortLeader", objNull])
    }
] call RPG_fnc_addQuestDialogueTopic;

[_questId, format ["%1 is hiding here. Talk to him, then bring him to safety.", _name], getPosATL _person]
    call RPG_fnc_setCivilianQuestTask;
[_giver, _questId, _person, _name, _goal select 0] spawn RPG_fnc_runEscort;
""
