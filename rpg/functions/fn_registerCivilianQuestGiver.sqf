// Server: lets an ambient civilian tell players about a job or an enemy camp as soon as they interact.
params [["_civilian", objNull]];

if (!isServer || {isNull _civilian}) exitWith {false};

if (isNil {_civilian getVariable "RPG_civilianQuestActive"}) then {
    _civilian setVariable ["RPG_civilianQuestActive", false];
};
[
    _civilian,
    "civilianquest:work",
    "",
    {
        params ["_civilian", "_player", "_args"];
        [_civilian, _player] call RPG_fnc_offerCivilianQuest;
    },
    [],
    {
        params ["_civilian", "_player", "_args"];
        !(_civilian getVariable ["RPG_civilianQuestActive", false])
    }
] call RPG_fnc_addDialogueTopic;

true
