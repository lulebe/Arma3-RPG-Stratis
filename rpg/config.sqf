RPG_maxActiveQuests = 3;

// Interaction
RPG_interactDistance = 3;
RPG_stateSchemaVersion = 5;
RPG_saveDebounceSeconds = 2;
RPG_xpPerLevel = 100;
RPG_maxCharacterLevel = 50;
RPG_nonExplosiveDamageMultiplier = 0.08;
RPG_nonExplosiveDamageIncrementCap = 0.08;
RPG_explosiveDamageMultiplier = 0.05;
RPG_explosiveDamageIncrementCap = 0.1;
RPG_downedDamageThreshold = 0.9;
RPG_downedDurationSeconds = 40;
RPG_reviveBaseSeconds = 10;
RPG_reviveMinimumSeconds = 2;
RPG_reviveDistance = 3;
RPG_healthRegenDelaySeconds = 60;
RPG_healthRegenIntervalSeconds = 20;
RPG_healthRegenAmount = 0.01;
RPG_skillEffectInterval = 0.5;
RPG_fatigueReductionPerStaminaRank = 0.1;
RPG_fatigueReductionPerStrengthRank = 0.05;
RPG_downedDurationIncreasePerStrengthRank = 20;
RPG_maxSkillFatigueReduction = 0.75;
RPG_weaponSkillOverrides = createHashMapFromArray [];

// Ambient civilians (server).
RPG_civilianEnabled = true;
RPG_civilianMaxCount = 30;
RPG_civilianTickSeconds = 4;
RPG_civilianSpawnMinDistance = 100;
RPG_civilianSpawnMaxDistance = 300;
RPG_civilianDespawnDistance = 450;
RPG_civilianWanderChance = 0.6;
RPG_civilianWanderRadius = 150;
RPG_civilianWaitMin = 8;
RPG_civilianWaitMax = 40;
RPG_civilianQuestChance = 0.1;
RPG_civilianQuestCooldownSeconds = 300;
RPG_civilianQuestCompleteCooldownSeconds = 600;
RPG_civilianQuestDonateAmount = 100;
RPG_civilianQuestReputation = 5;
RPG_civilianQuestTypes = ["donate", "message", "bag", "scout"];
RPG_civilianQuestRewards = createHashMapFromArray [
    ["donate", [10, 25]],
    ["message", [20, 50]],
    ["bag", [25, 75]],
    ["scout", [25, 60]]
];
RPG_civilianClasses = [
    "C_man_1", "C_man_polo_1_F", "C_man_polo_2_F", "C_man_polo_3_F",
    "C_man_polo_4_F", "C_man_polo_5_F", "C_man_polo_6_F", "C_man_shorts_1_F",
    "C_man_shorts_2_F", "C_man_hunter_1_F", "C_Man_casual_1_F", "C_Man_casual_2_F"
];
RPG_interactionMarkerColor = [1, 0.8, 0.1];

// Skill definitions: [skillId, maxRank, prerequisiteSkillIds]. Prices live in RPG_skillCosts.
RPG_skillDefinitions = [
    ["driving", 3, []],
    ["piloting", 3, []],
    ["stamina", 5, []],
    ["strength", 5, []],
    ["medical", 3, []],
    ["rifles", 1, []],
    ["machineGuns", 1, []],
    ["sniperRifles", 1, []],
    ["launchers", 1, []],
    ["explosives", 1, []]
];
RPG_skillNames = createHashMapFromArray [
    ["driving", "Driving"],
    ["piloting", "Pilot"],
    ["stamina", "Endurance"],
    ["strength", "Strength"],
    ["medical", "Medic"],
    ["rifles", "Rifles"],
    ["machineGuns", "Machine Gunner"],
    ["sniperRifles", "Marksman"],
    ["launchers", "Heavy Weapons"],
    ["explosives", "Demolitions"]
];
// Teaching prices as [skillPoints, money]. Any skill rank not listed in
// RPG_skillCosts costs RPG_skillCostDefault.
RPG_skillCostDefault = [1, 100];
// Overrides as [skillId, rank, skillPoints, money], e.g. ["driving", 2, 1, 250],
RPG_skillCosts = [
];

// Dialogue
RPG_dialogueEndLabel = "Goodbye.";
RPG_dialogueMinSeconds = 2;
RPG_dialogueSecondsPerCharacter = 0.06;
