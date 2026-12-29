// Skill effects: what the ranks of a skill do. Loaded by rpg\config.sqf.
// Names, ranks and training prices of the skills are in teachers.sqf.

// Seconds between two checks of fatigue and of the weapon in hand, connected drone and repair ability.
RPG_skillEffectInterval = 0.5;

// --- Endurance ---

// Share of newly gained fatigue that each Endurance rank takes away.
RPG_fatigueReductionPerStaminaRank = 0.1;
// Upper limit of that reduction for all ranks together.
RPG_maxSkillFatigueReduction = 0.75;

// --- Strength ---

// Share of the damage of every hit that each Strength rank takes away.
RPG_damageReductionPerStrengthRank = 0.05;
// Each Strength rank raises RPG_healthRegenAmount by this share.
RPG_healthRegenIncreasePerStrengthRank = 0.05;
// Seconds that each Strength rank adds to RPG_downedDurationSeconds.
RPG_downedDurationIncreasePerStrengthRank = 20;

// --- Weapons and drones ---

// Skill a weapon needs when the automatic detection gets it wrong, mostly for mod weapons.
// Records: [weapon class, skillId], e.g. ["myMod_customLMG", "machineGuns"].
RPG_weaponSkillOverrides = createHashMapFromArray [];
// Drones that need only rank 1: Darter and Pelican families. Other aerial drones need rank 3,
// everything else (ground drones) rank 2.
RPG_smallDroneClasses = ["UAV_01_base_F", "UAV_06_base_F"];
