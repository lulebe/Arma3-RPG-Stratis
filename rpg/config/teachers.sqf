// Teachers: the skills players can learn and what the training costs. Loaded by rpg\config.sqf.
// Which NPC teaches what is set on the NPC with RPG_fnc_registerSkillTeacher.
// What the skills do is in skillEffects.sqf.

// All skills and their highest rank. Records: [skillId, maxRank].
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
// Skill names shown to the players. Records: [skillId, name].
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
// Pictures of the skills in the Campaign Hub. A skill that is not listed gets a star.
// Records: [skillId, picture file].
RPG_skillIcons = createHashMapFromArray [
    ["driving", "rpg\ui\images\skill_driving_ca.paa"],
    ["piloting", "rpg\ui\images\skill_piloting_ca.paa"],
    ["drones", "rpg\ui\images\skill_drones_ca.paa"],
    ["stamina", "rpg\ui\images\skill_stamina_ca.paa"],
    ["strength", "rpg\ui\images\skill_strength_ca.paa"],
    ["medical", "rpg\ui\images\skill_medical_ca.paa"],
    ["rifles", "rpg\ui\images\skill_rifles_ca.paa"],
    ["machineGuns", "rpg\ui\images\skill_machineGuns_ca.paa"],
    ["sniperRifles", "rpg\ui\images\skill_sniperRifles_ca.paa"],
    ["launchers", "rpg\ui\images\skill_launchers_ca.paa"],
    ["explosives", "rpg\ui\images\skill_explosives_ca.paa"]
];

// Price of every skill rank that is not listed in RPG_skillCosts: [skillPoints, money].
RPG_skillCostDefault = [1, 1000];
// Special prices for single ranks.
// Records: [skillId, rank, skillPoints, money], e.g. ["driving", 2, 1, 250].
RPG_skillCosts = [
];
