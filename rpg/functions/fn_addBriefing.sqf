// Client: writes the tutorial for new players into the Briefing of the map screen. Runs at the start and after
// every respawn, where it only does something if Arma did not move the pages to the new body.
// Keep the pages short, and change them when the game changes. The price change in goodwill_co.paa is a drawn picture of
// RPG_civilianDiscountMax.
if (!hasInterface) exitWith {};

// Records: [title, picture in rpg\ui\images\briefing or "", lines].
private _pages = [
    ["Start here", "", [
        "Follow your first task to the funeral, then talk to Victor, who gives you a first home and sells pistols.",
        "Quests, enemy outposts and side jobs earn XP and credits.",
        "Spend them on training, gear, vehicles and homes.",
        "The campaign saves itself."
    ]],
    ["Spheres", "spheres", [
        "A yellow sphere means that you can do something here.",
        "Get close and hold the key shown on your screen. It can differ from the picture.",
        "People have quests, jobs, goods or training for you. A quest starts as soon as they tell you about it.",
        "A purple sphere is a merchant or teacher who has nothing new to tell you, only goods or training.",
        "The terminals and beds of your homes have spheres too."
    ]],
    ["Tasks and map", "map", [
        "Lost? Open the map (M) and click Tasks.",
        "Pick a task to read what to do. Locate shows where it is.",
        "Merchants and teachers are not on the map at first. Talk to them once, and they are marked for everyone."
    ]],
    ["Status bar and Hub", "status", [
        "Open the Campaign Hub with the mouse wheel.",
        "Operations lists all quests and their objectives.",
        "Some quests can be canceled there. A story quest that you cancel is gone for good.",
        "Money sends credits to other players."
    ]],
    ["Training", "training", [
        "Teachers train you for skill points and credits. The Hub only shows your skills.",
        format ["Every %1 XP is a new level with 1 skill point.", RPG_xpPerLevel],
        "Without training, you are moved out of the seat or your weapon is put away.",
        format [
            "Air Strike and Supply Drop need a key: set Use Action %1 and %2 under Custom Controls in Arma's controls menu.",
            RPG_airStrikeKey select [4], RPG_supplyDropKey select [4]
        ]
    ]],
    ["Buy once, keep forever", "unlock", [
        "Buying unlocks an item for you, for good.",
        "Merchants hand out nothing. Get the item at a terminal in any home you own.",
        "It is free there, as often as you like. Lost your gun or wrecked your car? Take a new one.",
        "Only ammunition, grenades and explosives cost money each time.",
        "You cannot take gear from the dead."
    ]],
    ["Homes", "homes", [
        "To buy a home, walk up to it and use the mouse wheel.",
        "One player pays, and it belongs to everyone.",
        "Terminals have your gear, ammunition and vehicles. Beds skip time for all players.",
        "Fast travel: click your home on the map while on foot."
    ]],
    ["Downed and revive", "down", [
        format ["You have %1 seconds until you die. Strength training adds more.", RPG_downedDurationSeconds],
        "A teammate next to you can revive you. No item is needed.",
        "You can only revive yourself when no other player is up.",
        format ["Wounds heal on their own after %1 seconds without damage.", RPG_healthRegenDelaySeconds],
        "If you die in multiplayer, you respawn with your gear."
    ]],
    ["Enemies", "", [
        "Enemies who see you nearby or get shot at come after you.",
        "Some outposts are quests that start when you get there, or when a civilian tells you about them.",
        "A cleared outpost stays empty."
    ]],
    ["Side jobs and goodwill", "goodwill", [
        "Civilians with a yellow sphere have a small job for you, or know where enemies are.",
        "Helping them raises goodwill, killing civilians lowers it.",
        "Goodwill changes the prices of training and civilian merchants. See Factions in the Hub.",
        "Open side jobs are lost when the mission restarts."
    ]],
    ["Playing together", "", [
        "Shared: quests, homes, goodwill and the map markers.",
        "Your own: level, skills, credits, unlocks and gear.",
        "Every online player gets the full quest reward."
    ]]
];

private _titles = (player allDiaryRecords "Diary") apply {_x select 1};
if (((_pages select 0) select 0) in _titles) exitWith {};

// Arma puts the newest record on top.
reverse _pages;
{
    _x params ["_title", "_picture", "_lines"];
    private _text = (_lines apply {"- " + _x}) joinString "<br/><br/>";
    if (_picture isNotEqualTo "") then {
        // Arma cuts off pictures that are wider than 370.
        _text = format ["<img image='rpg\ui\images\briefing\%1_co.paa' width='370' height='185'/><br/><br/>", _picture] + _text;
    };
    player createDiaryRecord ["Diary", [_title, _text]];
} forEach _pages;
