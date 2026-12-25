// Server: gives an ambient civilian the runtime civilian-work dialogue topic.
params [["_civilian", objNull]];

if (!isServer || {isNull _civilian}) exitWith {false};

if (isNil {_civilian getVariable "RPG_civilianQuestActive"}) then {
    _civilian setVariable ["RPG_civilianQuestActive", false];
};
if (isNil {_civilian getVariable "RPG_civilianQuestNextOffer"}) then {
    _civilian setVariable ["RPG_civilianQuestNextOffer", 0];
};

[
    _civilian,
    "civilianquest:work",
    "Ask for work",
    {
        params ["_civilian", "_player", "_args"];
        [_civilian, _player] call RPG_fnc_offerCivilianQuest;
    },
    [],
    {
        params ["_civilian", "_player", "_args"];
        !(_civilian getVariable ["RPG_civilianQuestActive", false]) &&
        {time >= (_civilian getVariable ["RPG_civilianQuestNextOffer", 0])}
    }
] call RPG_fnc_addDialogueTopic;

true
