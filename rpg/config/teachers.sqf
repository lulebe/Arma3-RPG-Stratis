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
    ["weapons", 3],
    ["explosives", 3],
    ["airStrike", 3],
    ["supplyDrop", 3],
    ["scavenger", 3],
    ["negotiator", 3]
];
// Skill names shown to the players. Records: [skillId, name].
RPG_skillNames = createHashMapFromArray [
    ["driving", "Driving"],
    ["piloting", "Pilot"],
    ["drones", "Drones"],
    ["stamina", "Endurance"],
    ["strength", "Strength"],
    ["medical", "Medic"],
    ["weapons", "Weapons"],
    ["explosives", "Explosives"],
    ["airStrike", "Air Strike"],
    ["supplyDrop", "Supply Drop"],
    ["scavenger", "Scavenger"],
    ["negotiator", "Negotiator"]
];
// What each rank teaches, shown in the teacher's list. Only for skills whose ranks unlock different things.
// Records: [skillId, [rank 1, rank 2, ...]].
RPG_skillRankNames = createHashMapFromArray [
    ["weapons", ["rifles", "machine guns", "sniper rifles"]],
    ["explosives", ["grenades", "charges", "launchers"]],
    ["supplyDrop", ["medical kits and magazines", "rockets and explosives", "vehicles"]],
    ["scavenger", ["money", "ammunition", "weapon unlocks"]],
    ["negotiator", ["merchants", "errands", "homes and goodwill"]]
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
    ["weapons", "rpg\ui\images\skill_rifles_ca.paa"],
    ["explosives", "rpg\ui\images\skill_explosives_ca.paa"],
    ["airStrike", "\a3\ui_f\data\gui\cfg\communicationmenu\cas_ca.paa"],
    ["supplyDrop", "\a3\ui_f\data\gui\cfg\communicationmenu\supplydrop_ca.paa"],
    ["scavenger", "\a3\ui_f\data\igui\cfg\holdactions\holdaction_search_ca.paa"],
    ["negotiator", "rpg\ui\images\page_money_ca.paa"]
];

// Prices are at civilian reputation 0. A better reputation lowers the money part, a worse one raises it,
// see RPG_civilianDiscountMax in merchants.sqf.

// Price of every skill rank that is not listed in RPG_skillCosts: [skillPoints, money].
// Endurance, Strength and Medic use it, because each of their ranks only adds more of the same.
RPG_skillCostDefault = [1, 1000];
// Prices of skills whose ranks unlock different things.
// Records: [skillId, [[skillPoints, money] of rank 1, of rank 2, ...]].
RPG_skillCosts = createHashMapFromArray [
    ["driving", [[1, 1000], [1, 1500], [1, 2000]]],
    ["piloting", [[1, 3000], [1, 4000], [1, 5000]]],
    ["drones", [[1, 1500], [1, 2500], [1, 4000]]],
    ["weapons", [[1, 1000], [1, 1500], [1, 2000]]],
    ["explosives", [[1, 1000], [1, 1500], [1, 2500]]],
    ["airStrike", [[1, 3000], [1, 4500], [1, 6000]]],
    ["supplyDrop", [[1, 1500], [1, 2000], [1, 3000]]],
    ["scavenger", [[1, 1000], [1, 1500], [1, 2000]]],
    ["negotiator", [[1, 1500], [1, 2000], [1, 2500]]]
];
