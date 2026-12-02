// Server: gives an ambient civilian a dialogue topic and interaction source together.
// The topic is a runtime placeholder until generated civilian quests are implemented.
params [["_civilian", objNull, [objNull]]];

if (!isServer || {isNull _civilian}) exitWith {false};

[
    _civilian,
    "civilianquest:work",
    "Ask for work",
    {
        params ["_civilian", "_player", "_args"];
        [_civilian, "I could use a hand, but I don't have a small job ready right now."] call RPG_fnc_dialogueSay;
        [_civilian, "Ask again later."] call RPG_fnc_dialogueSay;
        [_player] call RPG_fnc_endDialogue;
    },
    [],
    {true}
] call RPG_fnc_addDialogueTopic;

true
