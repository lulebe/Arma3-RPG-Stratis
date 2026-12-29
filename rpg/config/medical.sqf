// Medical settings: damage, downed state, revive and healing of players.
// Loaded by rpg\config.sqf. Damage goes from 0 (healthy) to 1 (dead).
// The bonuses of the Strength skill are in skillEffects.sqf.

// --- Damage ---

// Share of the normal damage that bullets and other non-explosive hits do.
RPG_nonExplosiveDamageMultiplier = 0.08;
// Most damage a single non-explosive hit can add.
RPG_nonExplosiveDamageIncrementCap = 0.08;
// Share of the normal damage that explosions do.
RPG_explosiveDamageMultiplier = 0.05;
// Most damage a single explosive hit can add.
RPG_explosiveDamageIncrementCap = 0.1;

// --- Downed and revive ---

// A player whose damage reaches this value is downed.
RPG_downedDamageThreshold = 0.9;
// Seconds a downed player has before they die. Strength adds more.
RPG_downedDurationSeconds = 40;
// Seconds a revive takes without the Medic skill. Every Medic rank halves it.
RPG_reviveBaseSeconds = 10;
// A revive never takes fewer seconds than this.
RPG_reviveMinimumSeconds = 2;
// How close, in metres, a player must be to revive a teammate.
RPG_reviveDistance = 3;

// --- Healing over time ---

// Seconds without new damage before healing starts.
RPG_healthRegenDelaySeconds = 10;
// Seconds between two healing steps.
RPG_healthRegenIntervalSeconds = 5;
// Damage removed by each healing step. Strength raises it.
RPG_healthRegenAmount = 0.05;
