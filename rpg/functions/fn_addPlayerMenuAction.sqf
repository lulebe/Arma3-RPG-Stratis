if (!hasInterface || {isNull player}) exitWith {};
if (player getVariable ["RPG_menuActionAdded", false]) exitWith {};

player setVariable ["RPG_menuActionAdded", true];
player addAction [
    "<t color='#C5D79B'>Campaign Hub</t>",
    {[] call RPG_fnc_openRpgMenu},
    nil,
    1.5,
    false,
    true,
    "",
    "alive _target"
];
