RPG_maxActiveQuests = 3;

// Interaction: key is the player's "User Action" slot (Controls > Custom). No default key is bound.
RPG_interactAction = "User1";
RPG_interactActionName = "Use Action 1";
RPG_interactDistance = 3;
RPG_stateSchemaVersion = 4;
RPG_saveDebounceSeconds = 2;
RPG_xpPerLevel = 100;
RPG_maxCharacterLevel = 50;
RPG_nonExplosiveDamageMultiplier = 0.25;
RPG_nonExplosiveDamageIncrementCap = 0.25;
RPG_explosiveDamageMultiplier = 0.1;
RPG_explosiveDamageIncrementCap = 0.2;
RPG_downedDamageThreshold = 0.9;
RPG_downedDurationSeconds = 120;
RPG_reviveBaseSeconds = 10;
RPG_reviveMinimumSeconds = 2;
RPG_reviveDistance = 3;
RPG_healthRegenDelaySeconds = 60;
RPG_healthRegenIntervalSeconds = 20;
RPG_healthRegenAmount = 0.01;
RPG_skillEffectInterval = 0.5;
RPG_fatigueReductionPerStaminaRank = 0.1;
RPG_fatigueReductionPerStrengthRank = 0.05;
RPG_maxSkillFatigueReduction = 0.75;
RPG_weaponSkillOverrides = createHashMapFromArray [];

// Ambient civilians (server). The count is hard-limited to 20 in code.
RPG_civilianEnabled = true;
RPG_civilianMaxCount = 16;
RPG_civilianTickSeconds = 4;
RPG_civilianSpawnMinDistance = 120;
RPG_civilianSpawnMaxDistance = 300;
RPG_civilianDespawnDistance = 450;
RPG_civilianWanderChance = 0.66;
RPG_civilianWanderRadius = 150;
RPG_civilianWaitMin = 8;
RPG_civilianWaitMax = 40;
RPG_civilianQuestChance = 0.25;
RPG_civilianMaxQuestGivers = 3;
RPG_civilianClasses = [
    "C_man_1", "C_man_polo_1_F", "C_man_polo_2_F", "C_man_polo_3_F",
    "C_man_polo_4_F", "C_man_polo_5_F", "C_man_polo_6_F", "C_man_shorts_1_F",
    "C_man_shorts_2_F", "C_man_hunter_1_F", "C_Man_casual_1_F", "C_Man_casual_2_F"
];
RPG_questMarkerColor = [1, 0.8, 0.1];

// Skill definitions: [skillId, maxRank, prerequisiteSkillIds]. Prices live in RPG_skillCosts.
RPG_skillDefinitions = [
    ["driving", 3, []],
    ["piloting", 3, []],
    ["stamina", 5, []],
    ["strength", 5, ["stamina"]],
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
