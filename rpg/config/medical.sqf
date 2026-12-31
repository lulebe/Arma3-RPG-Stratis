// Medical settings: damage, downed state, revive and healing of players.
// Loaded by rpg\config.sqf. Damage goes from 0 (healthy) to 1 (dead).
// The bonuses of the Strength skill are in skillEffects.sqf.

// --- Damage ---

// Share of the normal damage that bullets and other non-explosive hits do.
RPG_nonExplosiveDamageMultiplier = 0.11;
// Most damage a single non-explosive hit can add.
RPG_nonExplosiveDamageIncrementCap = 0.35;
// Share of the normal damage that explosions do.
RPG_explosiveDamageMultiplier = 0.25;
// Most damage a single explosive hit can add.
RPG_explosiveDamageIncrementCap = 0.6;

// --- Downed and revive ---

// A player whose damage reaches this value is downed.
RPG_downedDamageThreshold = 0.9;
// Seconds a downed player has before they die. Strength adds more.
RPG_downedDurationSeconds = 40;
// Seconds a revive takes: [without the Medic skill, at Medic rank 1, rank 2, rank 3].
RPG_reviveSeconds = [10, 7, 4, 2];
// How close, in metres, a player must be to revive a teammate.
RPG_reviveDistance = 3;
// Damage a player has right after a revive. 0.5 is 50% health.
RPG_reviveDamage = 0.5;

// --- Healing over time ---

// Seconds without new damage before healing starts.
RPG_healthRegenDelaySeconds = 10;
// Seconds between two healing steps.
RPG_healthRegenIntervalSeconds = 5;
// Damage removed by each healing step. Strength raises it.
RPG_healthRegenAmount = 0.05;
