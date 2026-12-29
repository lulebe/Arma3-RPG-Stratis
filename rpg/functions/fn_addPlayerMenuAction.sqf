if (!hasInterface || {isNull player}) exitWith {};
if (player getVariable ["RPG_menuActionAdded", false]) exitWith {};

player setVariable ["RPG_menuActionAdded", true];
player addAction [
    "<t color='#F2AD45'><img image='rpg\ui\images\page_overview_ca.paa'/> Campaign Hub</t>",
    {[] call RPG_fnc_openRpgMenu},
    nil,
    1.5,
    false,
    true,
    "",
    "alive _target"
];
