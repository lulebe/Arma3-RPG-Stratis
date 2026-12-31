// Skill effects: what the ranks of a skill do. Loaded by rpg\config.sqf.
// Names, ranks and training prices of the skills are in teachers.sqf.

// Seconds between two checks of fatigue and of the weapon in hand and the connected drone.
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

// --- Driving and Pilot ---

// Rank 3: how close to a vehicle, in metres from its outside, a player must be to repair it, and how many
// seconds that takes.
RPG_repairDistance = 2;
RPG_repairSeconds = 10;

// --- Weapons and drones ---

// Skill and rank a weapon needs when the automatic detection gets it wrong, mostly for mod weapons.
// Records: [weapon class, [skillId, rank]], e.g. ["myMod_customLMG", ["weapons", 2]].
RPG_weaponSkillOverrides = createHashMapFromArray [];
// Drones that need only rank 1: Darter and Pelican families. Other aerial drones need rank 3,
// everything else (ground drones) rank 2.
RPG_smallDroneClasses = ["UAV_01_base_F", "UAV_06_base_F"];

// --- Air Strike ---

// Key that calls the strike: "User1" to "User20" are "Use Action 1" to "Use Action 20" under
// Custom Controls in Arma's controls menu.
RPG_airStrikeKey = "User2";
// The lists below have one value per rank.
// What explodes (CfgAmmo class). The blast reaches about 20 m, 20 m and 50 m.
RPG_airStrikeCharges = ["SatchelCharge_Remote_Ammo", "SatchelCharge_Remote_Ammo", "Bo_GBU12_LGB"];
// Seconds from the key press to the explosion.
RPG_airStrikeDelaySeconds = [15, 8, 8];
// Seconds until the same player can call the next strike.
RPG_airStrikeCooldownSeconds = [180, 90, 90];
// Farthest target in metres, at most 5000.
RPG_airStrikeRange = 2000;
// The jet that flies over. It is only for show.
RPG_airStrikeJetClass = "B_Plane_Fighter_01_F";
// Speed of the jet in metres per second.
RPG_airStrikeJetSpeed = 220;
// Metres between the jet and the highest ground on its way.
RPG_airStrikeJetHeight = 150;
// Seconds the jet keeps flying after the explosion before it is removed.
RPG_airStrikeJetExitSeconds = 12;

// --- Supply Drop ---

// Key that calls the drop, like RPG_airStrikeKey above.
RPG_supplyDropKey = "User3";
// Farthest target in metres.
RPG_supplyDropRange = 500;
// Seconds until the same player can call the next drop.
RPG_supplyDropCooldownSeconds = 300;
// Money for one crate, and for one unlocked vehicle (rank 3).
RPG_supplyDropCratePrice = 500;
RPG_supplyDropVehiclePrice = 1500;
// The crate. What it normally contains is removed.
RPG_supplyDropCrateClass = "I_supplyCrate_F";
// Metres above the ground where the parachute opens, and its speed in metres per second.
RPG_supplyDropHeight = 120;
RPG_supplyDropSpeed = 8;
// How far from the target, in metres, the drop may land to find free ground.
RPG_supplyDropSearchRadius = 25;
// Seconds until a crate is removed. It stays longer while a player is this close, in metres.
RPG_supplyDropCrateSeconds = 900;
RPG_supplyDropCrateKeepDistance = 50;
// First Aid Kits in every crate.
RPG_supplyDropFirstAidKits = 5;
// Magazines for the main weapon, and as many for the pistol.
RPG_supplyDropMagazines = 8;
// From rank 2 on: rockets for the launcher the player carries.
RPG_supplyDropRockets = 2;
// From rank 2 on: grenades and explosives. Records: [magazine class, amount].
RPG_supplyDropExplosives = [
    ["HandGrenade", 4],
    ["SmokeShell", 4],
    ["1Rnd_HE_Grenade_shell", 4],
    ["DemoCharge_Remote_Mag", 2]
];

// --- Scavenger ---

// How close to a dead enemy, in metres, a player must be to search it, and how many seconds that takes.
RPG_scavengerDistance = 2.5;
RPG_scavengerSearchSeconds = 0.5;
// Money on each body: [least, most].
RPG_scavengerMoney = [10, 40];
// From rank 2 on, a body has ammunition for the main weapon and for the pistol. If some magazines of a
// weapon are not full, all of them are filled. Otherwise the player gets this many new ones per weapon.
RPG_scavengerMagazines = 1;
// No new magazines for a player who has this many, with the loaded one: [main weapon, pistol].
RPG_scavengerMagazineLimits = [6, 3];
// Rank 3: chance from 0 to 1 to unlock the enemy's weapon. Only weapons in RPG_merchantCatalog count.
RPG_scavengerUnlockChance = 0.05;

// --- Negotiator ---

// Rank 1: share that every merchant takes off the price.
RPG_negotiatorMerchantDiscount = 0.2;
// Rank 2: share added to the money for civilian errands.
RPG_negotiatorErrandBonus = 1.0;
// Rank 3: share taken off the price of homes.
RPG_negotiatorHomeDiscount = 0.5;
// Rank 3: part of RPG_civilianReputationPenalty that is left when the player kills a civilian.
RPG_negotiatorPenaltyFactor = 0.5;
