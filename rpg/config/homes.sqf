// Homes: purchase, map markers, vehicle terminal, beds and ammunition terminal.
// Loaded by rpg\config.sqf. Distances are in metres, times in seconds.
// Homes themselves are placed in Eden with RPG_fnc_registerHome.

// --- Purchase and markers ---

// Colour [red, green, blue, alpha] of the sphere and label of a home that is for sale.
RPG_homeSphereColor = [0.2, 0.55, 1, 1];
// Colour [red, green, blue, alpha] of the sphere and label of an owned home.
RPG_homeOwnedSphereColor = [0.28, 0.77, 0.27, 1];
// How close a player must be to see the name and price label.
RPG_homeDrawDistance = 100;
// How close a player must be to get the action that opens the purchase window. Height is ignored.
RPG_homePurchaseRadius = 12;
// How close to an owned home on the map the mouse must be to select it, in screen units (not metres).
RPG_homeMarkerHitRadius = 0.06;
// Map marker colour of an owned home.
RPG_homeMarkerColor = "#(0.28,0.77,0.27,1.00)";
// Map marker colour while the mouse is over it.
RPG_homeMarkerHoverColor = "#(0.70,0.54,0.12,1.00)";
// Space around the vehicle spawn marker that must be free before the terminal delivers a vehicle.
RPG_homeVehicleClearRadius = 7;

// --- Beds ---

// Times a player can sleep until.
// Records: [hour, menu label, time on the sleep screen, chance of valley fog, chance of moody clouds].
RPG_sleepOptions = [
    [8, "Next morning, 8 AM", "8:00 AM", 0.6, 0.7],
    [16, "Afternoon, 4 PM", "4:00 PM", 0.1, 0.5],
    [0, "Midnight, 12 AM", "12:00 AM", 0.25, 0.5]
];
// Time the sleep screen takes to fade in, and again to fade out.
RPG_sleepFadeSeconds = 2;
// Time the screen stays black in between.
RPG_sleepHoldSeconds = 5;
// Fog density at sea level, [minimum, maximum] of 0 to 1.
RPG_sleepFogDensity = [0.12, 0.25];
// How fast the fog thins out with height, so that it stays in the valleys: with 0.025 about half
// is left at 28 m and a tenth at 92 m.
RPG_sleepFogDecay = 0.025;
// Time the fog takes to lift after waking up. Keep this below RPG_weatherIntervalSeconds
// (weather.sqf): the engine runs only one fog or cloud change at a time.
RPG_sleepFogLiftSeconds = 3000;

// --- Ammunition terminal ---

// Goods that are always offered. Magazines for the equipped weapons are added automatically.
// Records: [categoryId, label, magazine classes, icon].
RPG_ammoStock = [
    ["grenades", "Grenades and Smoke", [
        "HandGrenade", "MiniGrenade",
        "SmokeShell", "SmokeShellRed", "SmokeShellGreen", "SmokeShellYellow",
        "SmokeShellPurple", "SmokeShellBlue", "SmokeShellOrange",
        "Chemlight_green", "Chemlight_red", "Chemlight_yellow", "Chemlight_blue"
    ], "rpg\ui\images\item_grenade_ca.paa"],
    ["explosives", "Explosives and Mines", [
        "DemoCharge_Remote_Mag", "SatchelCharge_Remote_Mag",
        "IEDUrbanSmall_Remote_Mag", "IEDLandSmall_Remote_Mag",
        "IEDUrbanBig_Remote_Mag", "IEDLandBig_Remote_Mag",
        "ClaymoreDirectionalMine_Remote_Mag", "APERSMine_Range_Mag", "APERSBoundingMine_Range_Mag",
        "APERSTripMine_Wire_Mag", "SLAMDirectionalMine_Wire_Mag", "ATMine_Range_Mag"
    ], "rpg\ui\images\skill_explosives_ca.paa"]
];
// Fixed prices per piece. These win over the three calculated prices below.
// Records: [magazine class, price].
RPG_ammoPrices = createHashMapFromArray [
    ["HandGrenade", 40],
    ["MiniGrenade", 30],
    ["Chemlight_green", 5],
    ["Chemlight_red", 5],
    ["Chemlight_yellow", 5],
    ["Chemlight_blue", 5],
    ["1Rnd_HE_Grenade_shell", 50],
    ["3Rnd_HE_Grenade_shell", 150],
    ["DemoCharge_Remote_Mag", 150],
    ["SatchelCharge_Remote_Mag", 350],
    ["IEDUrbanSmall_Remote_Mag", 120],
    ["IEDLandSmall_Remote_Mag", 120],
    ["IEDUrbanBig_Remote_Mag", 300],
    ["IEDLandBig_Remote_Mag", 300],
    ["ClaymoreDirectionalMine_Remote_Mag", 150],
    ["APERSMine_Range_Mag", 100],
    ["APERSBoundingMine_Range_Mag", 150],
    ["APERSTripMine_Wire_Mag", 120],
    ["SLAMDirectionalMine_Wire_Mag", 200],
    ["ATMine_Range_Mag", 300],
    ["RPG7_F", 150],
    ["RPG32_F", 250],
    ["RPG32_HE_F", 250],
    ["MRAWS_HEAT_F", 300],
    ["MRAWS_HE_F", 300],
    ["NLAW_F", 400],
    ["Titan_AA", 700],
    ["Titan_AP", 700],
    ["Titan_AT", 800]
];
// Bullet magazines cost rounds * hit * hit * this factor; about 30 for a 30-round 6.5 mm magazine.
RPG_ammoPriceBulletFactor = 0.01;
// Price of any other rocket or missile.
RPG_ammoPriceRocket = 400;
// Price of anything else, such as smoke grenades.
RPG_ammoPriceOther = 20;
