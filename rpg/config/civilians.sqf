// Ambient civilians: people who appear around players, and the small jobs they offer.
// Loaded by rpg\config.sqf. Distances are in metres, times in seconds, chances from 0 to 1.

// --- Number and appearance ---

// false turns ambient civilians off.
RPG_civilianEnabled = true;
// Most ambient civilians on the whole map at the same time.
RPG_civilianMaxCount = 20;
// Wanted civilians per building in spawn range, up to RPG_civilianMaxCount.
RPG_civilianPerBuilding = 0.5;
// Unit classes a civilian is picked from. Classes that are not installed are skipped.
RPG_civilianClasses = [
    "C_man_1", "C_man_polo_1_F", "C_man_polo_2_F", "C_man_polo_3_F",
    "C_man_polo_4_F", "C_man_polo_5_F", "C_man_polo_6_F", "C_man_shorts_1_F",
    "C_man_shorts_2_F", "C_man_hunter_1_F", "C_Man_casual_1_F", "C_Man_casual_2_F",
    "C_Man_casual_3_F", "C_Man_casual_4_F", "C_Man_casual_5_F", "C_Man_casual_6_F",
    "C_Man_casual_7_F_euro", "C_Man_smart_casual_1_F", "C_Man_smart_casual_2_F",
    "C_Man_formal_1_F", "C_Man_formal_2_F", "C_Man_formal_3_F", "C_Man_formal_4_F",
    "C_Man_Fisherman_01_F"
];

// --- Spawning and removal ---

// Eden area markers whose variable name starts with this (lower case) keep civilians out.
RPG_civilianNoSpawnPrefix = "civ_block";
// Time between two passes that remove far civilians and send wanderers onward.
RPG_civilianTickSeconds = 4;
// Time between two spawn passes.
RPG_civilianSpawnTickSeconds = 1;
// Civilians per spawn pass while fewer than half of the wanted number are around; otherwise 1.
RPG_civilianSpawnBurst = 4;
// Farthest a civilian spawns from the outside of a building.
RPG_civilianBuildingDistance = 15;
// Spawning is centred this far ahead of a moving player, in seconds of travel.
RPG_civilianLookAheadSeconds = 8;
// Upper limit of that distance ahead. Keep this at or below RPG_civilianDespawnDistance -
// RPG_civilianSpawnMaxDistance, or civilians ahead are removed when the player brakes.
RPG_civilianLookAheadMaxDistance = 150;
// Civilians never spawn closer to a player than this.
RPG_civilianSpawnMinDistance = 60;
// Closer than this, civilians only spawn where no player can see them.
RPG_civilianSpawnHiddenDistance = 200;
// Buildings within this distance of a player get civilians.
RPG_civilianSpawnMaxDistance = 300;
// Civilians farther than this from every player are removed.
RPG_civilianDespawnDistance = 450;

// --- Behaviour ---

// Chance that a new civilian walks between houses instead of standing still.
RPG_civilianWanderChance = 0.5;
// How far away the next house of a wandering civilian can be.
RPG_civilianWanderRadius = 150;
// Shortest wait of a wandering civilian before the next walk.
RPG_civilianWaitMin = 8;
// Longest wait of a wandering civilian before the next walk.
RPG_civilianWaitMax = 40;

// --- Reputation and jobs ---

// Change of the civilian reputation (-100 to 100) when a player kills a civilian.
RPG_civilianReputationPenalty = -5;
// Civilian reputation gained for each finished job.
RPG_civilianQuestReputation = 5;
// Chance that a standing civilian offers a job.
RPG_civilianQuestChance = 0.2;
// Kinds of jobs a civilian picks from at random. Remove one to stop it from being offered.
RPG_civilianQuestTypes = ["donate", "message", "bag", "scout"];
// Money the player gives away in a "donate" job.
RPG_civilianQuestDonateAmount = 50;
// Reward of each kind of job for every player. Records: [kind, [XP, money]].
RPG_civilianQuestRewards = createHashMapFromArray [
    ["donate", [20, 0]],
    ["message", [20, 50]],
    ["bag", [30, 75]],
    ["scout", [30, 60]]
];
