RPG_interactDistance = 3;
RPG_interactHoldSeconds = 0.25;
RPG_stateSchemaVersion = 8;
RPG_saveDebounceSeconds = 2;
RPG_xpPerLevel = 100;
RPG_levelUpNoticeSeconds = 4;
RPG_nonExplosiveDamageMultiplier = 0.08;
RPG_nonExplosiveDamageIncrementCap = 0.08;
RPG_explosiveDamageMultiplier = 0.05;
RPG_explosiveDamageIncrementCap = 0.1;
RPG_downedDamageThreshold = 0.9;
RPG_downedDurationSeconds = 40;
RPG_reviveBaseSeconds = 10;
RPG_reviveMinimumSeconds = 2;
RPG_reviveDistance = 3;
RPG_healthRegenDelaySeconds = 10;
RPG_healthRegenIntervalSeconds = 5;
RPG_healthRegenAmount = 0.05;
RPG_skillEffectInterval = 0.5;
RPG_fatigueReductionPerStaminaRank = 0.1;
RPG_damageReductionPerStrengthRank = 0.05;
RPG_healthRegenIncreasePerStrengthRank = 0.05;
RPG_downedDurationIncreasePerStrengthRank = 20;
RPG_maxSkillFatigueReduction = 0.75;
RPG_weaponSkillOverrides = createHashMapFromArray [];
// Drones that need only rank 1: Darter and Pelican families. Other aerial drones need rank 3,
// everything else (ground drones) rank 2.
RPG_smallDroneClasses = ["UAV_01_base_F", "UAV_06_base_F"];

// Ambient civilians (server).
RPG_civilianEnabled = true;
RPG_civilianMaxCount = 20;
// Eden area markers whose variable name starts with this (lower case) keep civilians out.
RPG_civilianNoSpawnPrefix = "civ_block";
// Removal and wandering run every RPG_civilianTickSeconds, spawning every RPG_civilianSpawnTickSeconds.
RPG_civilianTickSeconds = 4;
RPG_civilianSpawnTickSeconds = 1;
// Civilians per spawn pass while fewer than half of the wanted number are around; otherwise 1.
RPG_civilianSpawnBurst = 4;
// Wanted civilians per building in spawn range, up to RPG_civilianMaxCount.
RPG_civilianPerBuilding = 0.5;
// Farthest a civilian spawns from the outside of a building.
RPG_civilianBuildingDistance = 15;
// Spawning is centred this far ahead of a moving player.
RPG_civilianLookAheadSeconds = 8;
// Keep this at or below RPG_civilianDespawnDistance - RPG_civilianSpawnMaxDistance, or civilians
// ahead are removed when the player brakes.
RPG_civilianLookAheadMaxDistance = 150;
RPG_civilianSpawnMinDistance = 60;
// Closer than this, civilians only spawn where no player can see them.
RPG_civilianSpawnHiddenDistance = 200;
RPG_civilianSpawnMaxDistance = 300;
RPG_civilianDespawnDistance = 450;
RPG_civilianWanderChance = 0.5;
RPG_civilianWanderRadius = 150;
RPG_civilianWaitMin = 8;
RPG_civilianWaitMax = 40;
RPG_civilianQuestChance = 0.2;
RPG_civilianReputationPenalty = -5;
RPG_civilianQuestDonateAmount = 50;
RPG_civilianQuestReputation = 5;
RPG_civilianQuestTypes = ["donate", "message", "bag", "scout"];
RPG_civilianQuestRewards = createHashMapFromArray [
    ["donate", [20, 0]],
    ["message", [20, 50]],
    ["bag", [30, 75]],
    ["scout", [30, 60]]
];
RPG_civilianClasses = [
    "C_man_1", "C_man_polo_1_F", "C_man_polo_2_F", "C_man_polo_3_F",
    "C_man_polo_4_F", "C_man_polo_5_F", "C_man_polo_6_F", "C_man_shorts_1_F",
    "C_man_shorts_2_F", "C_man_hunter_1_F", "C_Man_casual_1_F", "C_Man_casual_2_F"
];
RPG_interactionMarkerColor = [1, 0.8, 0.1];

//homes
RPG_homeSphereColor = [0.2, 0.55, 1, 1];
RPG_homeDrawDistance = 100;
RPG_homeOwnedSphereColor = [0.28, 0.77, 0.27, 1];
RPG_homePurchaseRadius = 12;
RPG_homeMarkerHitRadius = 0.06;
RPG_homeMarkerColor = "#(0.28,0.77,0.27,1.00)";
RPG_homeMarkerHoverColor = "#(0.70,0.54,0.12,1.00)";
RPG_homeVehicleClearRadius = 7;

// Home beds. Records: [hour, menu label, time on the sleep screen, chance of valley fog,
// chance of moody clouds].
RPG_sleepOptions = [
    [8, "Next morning, 8 AM", "8:00 AM", 0.6, 0.7],
    [16, "Afternoon, 4 PM", "4:00 PM", 0.1, 0.5],
    [0, "Midnight, 12 AM", "12:00 AM", 0.25, 0.5]
];
RPG_sleepFadeSeconds = 2;
RPG_sleepHoldSeconds = 5;
// Fog density at sea level, [minimum, maximum] of 0 to 1. It thins out with height by the decay
// value, so it stays in the valleys: about half is left at 28 m and a tenth at 92 m.
RPG_sleepFogDensity = [0.12, 0.25];
RPG_sleepFogDecay = 0.025;
// Keep this below RPG_weatherIntervalSeconds: the engine runs only one fog or cloud change at a time.
RPG_sleepFogLiftSeconds = 3000;

// Weather. Every interval it slowly changes to new random values; sleeping restarts the interval.
RPG_weatherIntervalSeconds = 3600;
// Short on purpose: visible clouds lag well behind the set transition time.
RPG_weatherTransitionSeconds = 300;
// Clouds, [minimum, maximum] of 0 (blue sky) to 1 (storm). Weather is either fair or moody, and
// only moody weather can bring rain, always with the heavier rain clouds.
RPG_weatherFairOvercast = [0, 0.5];
RPG_weatherMoodyOvercast = [0.65, 0.85];
RPG_weatherRainOvercast = [0.85, 1];
// Chance of moody weather at the hourly change. Beds have their own chance in RPG_sleepOptions.
RPG_weatherMoodyChance = 0.5;
// Chance that moody weather brings rain.
RPG_weatherRainChance = 0.4;
// During play, rain waits until the clouds have grown to this value (the engine needs about 0.7).
RPG_weatherRainStartOvercast = 0.8;
RPG_weatherRainMax = 0.6;
// Metres per second.
RPG_weatherWindMax = 6;

// Vehicle spawn points (server).
RPG_vehicleSpawnTickSeconds = 60;
// Any vehicle within this distance of a spawn point blocks it, and an empty vehicle farther away is removed.
RPG_vehicleSpawnRadius = 7;
// No vehicle is removed while a player is closer than this.
RPG_vehicleKeepDistance = 100;

// Home ammunition terminal. Magazines for the equipped weapons are added to this stock automatically.
// Records: [categoryId, label, magazine classes].
RPG_ammoStock = [
    ["grenades", "Grenades and Smoke", [
        "HandGrenade", "MiniGrenade",
        "SmokeShell", "SmokeShellRed", "SmokeShellGreen", "SmokeShellYellow",
        "SmokeShellPurple", "SmokeShellBlue", "SmokeShellOrange",
        "Chemlight_green", "Chemlight_red", "Chemlight_yellow", "Chemlight_blue"
    ]],
    ["explosives", "Explosives and Mines", [
        "DemoCharge_Remote_Mag", "SatchelCharge_Remote_Mag",
        "IEDUrbanSmall_Remote_Mag", "IEDLandSmall_Remote_Mag",
        "IEDUrbanBig_Remote_Mag", "IEDLandBig_Remote_Mag",
        "ClaymoreDirectionalMine_Remote_Mag", "APERSMine_Range_Mag", "APERSBoundingMine_Range_Mag",
        "APERSTripMine_Wire_Mag", "SLAMDirectionalMine_Wire_Mag", "ATMine_Range_Mag"
    ]]
];
// Bullets cost rounds * hit * hit * factor; about 30 for a 30-round 6.5 mm magazine.
RPG_ammoPriceBulletFactor = 0.01;
RPG_ammoPriceRocket = 400;
RPG_ammoPriceOther = 20;
// Fixed prices per piece. These win over the three defaults above.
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


// Dialogue
RPG_dialogueEndLabel = "Goodbye.";
RPG_dialogueMinSeconds = 2;
RPG_dialogueSecondsPerCharacter = 0.06;

// Teaching prices as [skillPoints, money]. Any skill rank not listed in
// RPG_skillCosts costs RPG_skillCostDefault.
RPG_skillCostDefault = [1, 1000];
// Overrides as [skillId, rank, skillPoints, money], e.g. ["driving", 2, 1, 250],
RPG_skillCosts = [
];
// Skill definitions: [skillId, maxRank]. Prices live in RPG_skillCosts.
RPG_skillDefinitions = [
    ["driving", 3],
    ["piloting", 3],
    ["drones", 3],
    ["stamina", 5],
    ["strength", 5],
    ["medical", 3],
    ["rifles", 1],
    ["machineGuns", 1],
    ["sniperRifles", 1],
    ["launchers", 1],
    ["explosives", 1]
];
RPG_skillNames = createHashMapFromArray [
    ["driving", "Driving"],
    ["piloting", "Pilot"],
    ["drones", "Drones"],
    ["stamina", "Endurance"],
    ["strength", "Strength"],
    ["medical", "Medic"],
    ["rifles", "Rifles"],
    ["machineGuns", "Machine Gunner"],
    ["sniperRifles", "Marksman"],
    ["launchers", "Heavy Weapons"],
    ["explosives", "Demolitions"]
];

// Merchant unlocks
RPG_civilianMerchantDiscountMax = 0.25;
RPG_merchantCategoryDefinitions = [
    ["vehicle_civilian", "Civilian Vehicles", "vehicle", 10],
    ["vehicle_light", "Light Military Vehicles", "vehicle", 20],
    ["vehicle_support", "Support Vehicles", "vehicle", 30],
    ["vehicle_armor", "Armored Vehicles", "vehicle", 40],
    ["vehicle_air", "Aircraft", "vehicle", 50],
    ["gear_handgun", "Handguns", "gear", 60],
    ["gear_smg", "Submachine Guns", "gear", 70],
    ["gear_rifle", "Assault Rifles", "gear", 80],
    ["gear_marksman", "Marksman Rifles", "gear", 90],
    ["gear_sniper", "Sniper Rifles", "gear", 100],
    ["gear_machinegun", "Machine Guns", "gear", 110],
    ["gear_launcherdumb", "Dumb-Fire Launchers", "gear", 120],
    ["gear_launcherlock", "Lock-On Launchers", "gear", 130],
    ["gear_optics", "Optics and Electronics", "gear", 140],
    ["gear_uniform", "Uniforms", "gear", 150],
    ["gear_vest", "Vests", "gear", 160],
    ["gear_headgear", "Headgear", "gear", 170],
    ["gear_backpack", "Backpacks", "gear", 180],
    ["gear_utility", "Utility Gear", "gear", 190]
];

RPG_merchantCatalog = [
    ["C_Hatchback_01_F", "vehicle_civilian", 2000, "vehicle"],
    ["C_Hatchback_01_sport_F", "vehicle_civilian", 2600, "vehicle"],
    ["C_Offroad_01_F", "vehicle_civilian", 1800, "vehicle"],
    ["C_Offroad_01_repair_F", "vehicle_civilian", 2600, "vehicle"],
    ["C_Quadbike_01_F", "vehicle_civilian", 800, "vehicle"],
    ["C_SUV_01_F", "vehicle_civilian", 2400, "vehicle"],
    ["C_Van_01_transport_F", "vehicle_civilian", 2200, "vehicle"],
    ["C_Van_01_box_F", "vehicle_civilian", 2600, "vehicle"],
    ["C_Van_01_fuel_F", "vehicle_civilian", 2800, "vehicle"],
    ["C_Truck_02_transport_F", "vehicle_civilian", 3800, "vehicle"],
    ["C_Truck_02_covered_F", "vehicle_civilian", 4200, "vehicle"],
    ["C_Truck_02_fuel_F", "vehicle_civilian", 5000, "vehicle"],
    ["C_Kart_01_F", "vehicle_civilian", 1200, "vehicle"],

    ["I_G_Offroad_01_F", "vehicle_light", 3500, "vehicle"],
    ["I_G_Offroad_01_armed_F", "vehicle_light", 7000, "vehicle"],
    ["I_G_Offroad_01_AT_F", "vehicle_light", 8500, "vehicle"],
    ["I_MRAP_03_F", "vehicle_light", 8000, "vehicle"],
    ["I_MRAP_03_hmg_F", "vehicle_light", 11000, "vehicle"],
    ["I_MRAP_03_gmg_F", "vehicle_light", 13000, "vehicle"],
    ["I_Quadbike_01_F", "vehicle_light", 1200, "vehicle"],
    ["I_Truck_02_transport_F", "vehicle_light", 5500, "vehicle"],
    ["I_Truck_02_covered_F", "vehicle_light", 6500, "vehicle"],
    ["I_G_Van_02_transport_F", "vehicle_light", 4200, "vehicle"],
    ["I_G_Van_02_vehicle_F", "vehicle_light", 4000, "vehicle"],

    ["I_Truck_02_box_F", "vehicle_support", 8000, "vehicle"],
    ["I_Truck_02_medical_F", "vehicle_support", 9000, "vehicle"],
    ["I_Truck_02_fuel_F", "vehicle_support", 9500, "vehicle"],
    ["I_Truck_02_Ammo_F", "vehicle_support", 11000, "vehicle"],
    ["I_Truck_02_MRL_F", "vehicle_support", 30000, "vehicle"],
    ["I_E_Truck_02_MRL_F", "vehicle_support", 30000, "vehicle"],
    ["I_APC_Wheeled_03_cannon_F", "vehicle_armor", 30000, "vehicle"],
    ["I_APC_tracked_03_cannon_F", "vehicle_armor", 32000, "vehicle"],
    ["I_LT_01_cannon_F", "vehicle_armor", 20000, "vehicle"],
    ["I_LT_01_AT_F", "vehicle_armor", 22000, "vehicle"],
    ["I_LT_01_AA_F", "vehicle_armor", 24000, "vehicle"],
    ["I_LT_01_scout_F", "vehicle_armor", 18000, "vehicle"],
    ["I_MBT_03_cannon_F", "vehicle_armor", 40000, "vehicle"],
    ["I_MBT_03_command_F", "vehicle_armor", 42000, "vehicle"],

    ["I_Heli_light_03_unarmed_F", "vehicle_air", 28000, "vehicle"],
    ["I_Heli_light_03_F", "vehicle_air", 36000, "vehicle"],
    ["I_Heli_light_03_dynamicLoadout_F", "vehicle_air", 42000, "vehicle"],
    ["I_Heli_Transport_02_F", "vehicle_air", 40000, "vehicle"],
    ["I_Heli_light_03_v2_F", "vehicle_air", 36000, "vehicle"],
    ["I_Plane_Fighter_03_A_F", "vehicle_air", 48000, "vehicle"],
    ["I_Plane_Fighter_03_CAS_F", "vehicle_air", 50000, "vehicle"],
    ["I_Plane_Fighter_04_F", "vehicle_air", 50000, "vehicle"],
    ["I_UAV_01_F", "vehicle_air", 5000, "vehicle"],
    ["I_UAV_02_dynamicLoadout_F", "vehicle_air", 38000, "vehicle"],

    ["hgun_P07_F", "gear_handgun", 500, "weapon"],
    ["hgun_P07_khk_F", "gear_handgun", 500, "weapon"],
    ["hgun_Rook40_F", "gear_handgun", 550, "weapon"],
    ["hgun_ACPC2_F", "gear_handgun", 650, "weapon"],
    ["hgun_Pistol_heavy_01_F", "gear_handgun", 900, "weapon"],
    ["hgun_Pistol_heavy_02_F", "gear_handgun", 850, "weapon"],
    ["hgun_Pistol_Signal_F", "gear_handgun", 300, "weapon"],

    ["SMG_01_F", "gear_smg", 1400, "weapon"],
    ["SMG_02_F", "gear_smg", 1500, "weapon"],
    ["SMG_03_TR_black", "gear_smg", 1700, "weapon"],
    ["SMG_05_F", "gear_smg", 1300, "weapon"],
    ["hgun_PDW2000_F", "gear_smg", 1100, "weapon"],

    ["arifle_MX_F", "gear_rifle", 4000, "weapon"],
    ["arifle_MX_Black_F", "gear_rifle", 4000, "weapon"],
    ["arifle_MX_khk_F", "gear_rifle", 4000, "weapon"],
    ["arifle_MXC_F", "gear_rifle", 3600, "weapon"],
    ["arifle_MXC_Black_F", "gear_rifle", 3600, "weapon"],
    ["arifle_MXC_khk_F", "gear_rifle", 3600, "weapon"],
    ["arifle_Katiba_F", "gear_rifle", 3900, "weapon"],
    ["arifle_Katiba_C_F", "gear_rifle", 3700, "weapon"],
    ["arifle_MSBS65_F", "gear_rifle", 4400, "weapon"],
    ["arifle_MSBS65_black_F", "gear_rifle", 4400, "weapon"],
    ["arifle_MSBS65_camo_F", "gear_rifle", 4400, "weapon"],
    ["arifle_TRG21_F", "gear_rifle", 3400, "weapon"],
    ["arifle_TRG20_F", "gear_rifle", 3200, "weapon"],
    ["arifle_TRG21_GL_F", "gear_rifle", 4800, "weapon"],
    ["arifle_AK12_F", "gear_rifle", 4200, "weapon"],
    ["arifle_AK12_lush_F", "gear_rifle", 4200, "weapon"],
    ["arifle_AKM_F", "gear_rifle", 2600, "weapon"],
    ["arifle_AKS_F", "gear_rifle", 2400, "weapon"],
    ["arifle_CTAR_blk_F", "gear_rifle", 3800, "weapon"],
    ["arifle_CTAR_ghex_F", "gear_rifle", 3800, "weapon"],
    ["arifle_Mk20_F", "gear_rifle", 3600, "weapon"],
    ["arifle_Mk20C_F", "gear_rifle", 3400, "weapon"],
    ["arifle_Mk20_GL_F", "gear_rifle", 4600, "weapon"],
    ["arifle_SPAR_01_blk_F", "gear_rifle", 4200, "weapon"],
    ["arifle_SPAR_01_khk_F", "gear_rifle", 4200, "weapon"],
    ["arifle_SPAR_01_snd_F", "gear_rifle", 4200, "weapon"],
    ["arifle_SPAR_02_blk_F", "gear_rifle", 4400, "weapon"],
    ["arifle_SPAR_03_blk_F", "gear_marksman", 5600, "weapon"],
    ["arifle_SPAR_03_khk_F", "gear_marksman", 5600, "weapon"],
    ["arifle_SPAR_03_snd_F", "gear_marksman", 5600, "weapon"],

    ["arifle_MXM_F", "gear_marksman", 6500, "weapon"],
    ["arifle_MXM_Black_F", "gear_marksman", 6500, "weapon"],
    ["arifle_MXM_khk_F", "gear_marksman", 6500, "weapon"],
    ["srifle_DMR_01_F", "gear_marksman", 6000, "weapon"],
    ["srifle_DMR_03_F", "gear_marksman", 7200, "weapon"],
    ["srifle_DMR_03_khaki_F", "gear_marksman", 7200, "weapon"],
    ["srifle_DMR_03_tan_F", "gear_marksman", 7200, "weapon"],
    ["srifle_DMR_03_multicam_F", "gear_marksman", 7200, "weapon"],
    ["srifle_DMR_03_woodland_F", "gear_marksman", 7200, "weapon"],
    ["srifle_DMR_06_camo_F", "gear_marksman", 6800, "weapon"],
    ["srifle_DMR_06_hunter_F", "gear_marksman", 6800, "weapon"],
    ["srifle_DMR_07_blk_F", "gear_marksman", 6200, "weapon"],
    ["srifle_DMR_07_ghex_F", "gear_marksman", 6200, "weapon"],
    ["srifle_DMR_07_hex_F", "gear_marksman", 6200, "weapon"],

    ["srifle_GM6_F", "gear_sniper", 9000, "weapon"],
    ["srifle_GM6_camo_F", "gear_sniper", 9000, "weapon"],
    ["srifle_GM6_ghex_F", "gear_sniper", 9000, "weapon"],
    ["srifle_LRR_F", "gear_sniper", 10000, "weapon"],
    ["srifle_LRR_camo_F", "gear_sniper", 10000, "weapon"],
    ["srifle_LRR_tna_F", "gear_sniper", 10000, "weapon"],
    ["srifle_LRR_SOS_F", "gear_sniper", 10500, "weapon"],
    ["srifle_DMR_02_F", "gear_sniper", 8000, "weapon"],
    ["srifle_DMR_02_camo_F", "gear_sniper", 8000, "weapon"],
    ["srifle_DMR_02_sniper_F", "gear_sniper", 8000, "weapon"],
    ["srifle_DMR_05_blk_F", "gear_sniper", 8500, "weapon"],
    ["srifle_DMR_05_hex_F", "gear_sniper", 8500, "weapon"],
    ["srifle_DMR_05_tan_f", "gear_sniper", 8500, "weapon"],

    ["LMG_Mk200_F", "gear_machinegun", 7000, "weapon"],
    ["LMG_Mk200_B_F", "gear_machinegun", 7000, "weapon"],
    ["LMG_Zafir_F", "gear_machinegun", 8000, "weapon"],
    ["LMG_03_F", "gear_machinegun", 6500, "weapon"],
    ["MMG_01_tan_F", "gear_machinegun", 9500, "weapon"],
    ["MMG_01_hex_F", "gear_machinegun", 9500, "weapon"],
    ["MMG_02_camo_F", "gear_machinegun", 10000, "weapon"],
    ["MMG_02_black_F", "gear_machinegun", 10000, "weapon"],
    ["MMG_02_sand_F", "gear_machinegun", 10000, "weapon"],

    ["launch_RPG32_F", "gear_launcherdumb", 7000, "weapon"],
    ["launch_RPG32_ghex_F", "gear_launcherdumb", 7000, "weapon"],
    ["launch_RPG32_green_F", "gear_launcherdumb", 7000, "weapon"],
    ["launch_RPG7_F", "gear_launcherdumb", 5500, "weapon"],
    ["launch_NLAW_F", "gear_launcherdumb", 9000, "weapon"],
    ["launch_MRAWS_olive_F", "gear_launcherdumb", 8500, "weapon"],
    ["launch_MRAWS_sand_F", "gear_launcherdumb", 8500, "weapon"],
    ["launch_MRAWS_olive_rail_F", "gear_launcherlock", 12000, "weapon"],
    ["launch_MRAWS_sand_rail_F", "gear_launcherlock", 12000, "weapon"],
    ["launch_I_Titan_short_F", "gear_launcherlock", 16000, "weapon"],
    ["launch_O_Titan_short_F", "gear_launcherlock", 16000, "weapon"],
    ["launch_B_Titan_short_F", "gear_launcherlock", 16000, "weapon"],
    ["launch_I_Titan_F", "gear_launcherlock", 15000, "weapon"],
    ["launch_O_Titan_F", "gear_launcherlock", 15000, "weapon"],
    ["launch_B_Titan_F", "gear_launcherlock", 15000, "weapon"],

    ["Binocular", "gear_optics", 7000, "weapon"],
    ["Rangefinder", "gear_optics", 9000, "weapon"],
    ["Laserdesignator_01_khk_F", "gear_optics", 12000, "weapon"],
    ["Laserdesignator_03", "gear_optics", 12000, "weapon"],
    ["Laserdesignator", "gear_optics", 12000, "weapon"],
    ["NVGoggles", "gear_optics", 8000, "weapon"],
    ["NVGoggles_OPFOR", "gear_optics", 8000, "weapon"],
    ["NVGoggles_INDEP", "gear_optics", 8000, "weapon"],
    ["NVGoggles_tna_F", "gear_optics", 9000, "weapon"],
    ["O_NVGoggles_hex_F", "gear_optics", 9000, "weapon"],
    ["I_NVGoggles_F", "gear_optics", 9000, "weapon"],

    ["U_I_CombatUniform", "gear_uniform", 900, "weapon"],
    ["U_I_CombatUniform_shortsleeve", "gear_uniform", 850, "weapon"],
    ["U_I_CombatUniform_tshirt", "gear_uniform", 850, "weapon"],
    ["U_I_OfficerUniform", "gear_uniform", 1100, "weapon"],
    ["U_I_G_Story_Protagonist_F", "gear_uniform", 1200, "weapon"],
    ["U_I_G_resistanceLeader_F", "gear_uniform", 1400, "weapon"],
    ["U_I_GhillieSuit", "gear_uniform", 5200, "weapon"],
    ["U_I_FullGhillie_sard", "gear_uniform", 12000, "weapon"],
    ["U_I_FullGhillie_ard", "gear_uniform", 12000, "weapon"],
    ["U_I_FullGhillie_lsh", "gear_uniform", 12000, "weapon"],
    ["U_I_HeliPilotCoveralls", "gear_uniform", 1800, "weapon"],
    ["U_I_Wetsuit", "gear_uniform", 2200, "weapon"],
    ["U_I_C_Soldier_Bandit_1_F", "gear_uniform", 750, "weapon"],
    ["U_I_C_Soldier_Bandit_2_F", "gear_uniform", 750, "weapon"],
    ["U_I_C_Soldier_Bandit_3_F", "gear_uniform", 750, "weapon"],
    ["U_I_C_Soldier_Bandit_4_F", "gear_uniform", 750, "weapon"],
    ["U_I_C_Soldier_Bandit_5_F", "gear_uniform", 750, "weapon"],
    ["U_I_C_Soldier_Para_1_F", "gear_uniform", 950, "weapon"],
    ["U_I_C_Soldier_Para_2_F", "gear_uniform", 950, "weapon"],
    ["U_I_C_Soldier_Para_3_F", "gear_uniform", 950, "weapon"],
    ["U_I_C_Soldier_Para_4_F", "gear_uniform", 950, "weapon"],
    ["U_I_C_Soldier_Para_5_F", "gear_uniform", 950, "weapon"],

    ["V_PlateCarrierIA1_dgtl", "gear_vest", 2200, "weapon"],
    ["V_PlateCarrierIA2_dgtl", "gear_vest", 2800, "weapon"],
    ["V_PlateCarrierIAGL_dgtl", "gear_vest", 3600, "weapon"],
    ["V_TacVest_oli", "gear_vest", 1000, "weapon"],
    ["V_TacVest_camo", "gear_vest", 1100, "weapon"],
    ["V_RebreatherIA", "gear_vest", 1800, "weapon"],
    ["V_Chestrig_oli", "gear_vest", 800, "weapon"],
    ["V_HarnessO_ghex_F", "gear_vest", 1300, "weapon"],

    ["H_HelmetIA", "gear_headgear", 1500, "weapon"],
    ["H_HelmetIA_net", "gear_headgear", 1600, "weapon"],
    ["H_HelmetIA_camo", "gear_headgear", 1800, "weapon"],
    ["H_MilCap_dgtl", "gear_headgear", 400, "weapon"],
    ["H_Booniehat_dgtl", "gear_headgear", 500, "weapon"],
    ["H_Booniehat_indp", "gear_headgear", 500, "weapon"],
    ["H_Cap_oli_hs", "gear_headgear", 300, "weapon"],
    ["H_Cap_blk", "gear_headgear", 300, "weapon"],
    ["H_PASGT_basic_olive_F", "gear_headgear", 1000, "weapon"],
    ["H_PASGT_basic_black_F", "gear_headgear", 1000, "weapon"],

    ["B_AssaultPack_dgtl", "gear_backpack", 1000, "vehicle"],
    ["B_AssaultPack_rgr", "gear_backpack", 1000, "vehicle"],
    ["B_FieldPack_oli", "gear_backpack", 1200, "vehicle"],
    ["B_FieldPack_khk", "gear_backpack", 1200, "vehicle"],
    ["B_Kitbag_sgg", "gear_backpack", 1800, "vehicle"],
    ["B_Carryall_khk", "gear_backpack", 2200, "vehicle"],
    ["B_Carryall_oli", "gear_backpack", 2200, "vehicle"],
    ["B_Bergen_dgtl_F", "gear_backpack", 2600, "vehicle"],
    ["B_ViperLightHarness_oli_F", "gear_backpack", 2800, "vehicle"],
    ["B_ViperHarness_oli_F", "gear_backpack", 3200, "vehicle"],
    ["B_Parachute", "gear_backpack", 1600, "vehicle"],

    ["FirstAidKit", "gear_utility", 250, "weapon"],
    ["Medikit", "gear_utility", 2200, "weapon"],
    ["ToolKit", "gear_utility", 1200, "weapon"],
    ["MineDetector", "gear_utility", 1800, "weapon"],
    ["ItemGPS", "gear_utility", 900, "weapon"],
    ["ItemMap", "gear_utility", 100, "weapon"],
    ["ItemCompass", "gear_utility", 100, "weapon"],
    ["ItemWatch", "gear_utility", 100, "weapon"],
    ["ItemRadio", "gear_utility", 500, "weapon"]
];
