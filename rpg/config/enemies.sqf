// Enemy behaviour: AI groups of a side hostile to a player leave their post and hunt that player.
// Loaded by rpg\config.sqf. Distances are in metres, times in seconds.
// Exceptions for single groups: RPG_noHunt, see "Hunting enemies" in docs\quest-authoring.md.

// --- When they start ---

// A group starts to hunt when one of its soldiers sees a player closer than this. Being shot at
// starts it at any distance up to RPG_huntMaxDistance. Hearing shots is not enough, so a fight does
// not pull in the next outpost.
RPG_huntNoticeDistance = 100;

// --- How far and how long ---

// A group only hunts players who are this close to the place where its hunt started.
RPG_huntMaxDistance = 250;
// The group gives up and goes back when it has not seen or been shot at by a player for this long.
RPG_huntGiveUpSeconds = 60;
// A group that starts a new hunt within this time after the last one still measures from the old
// place, so it cannot be lured away step by step.
RPG_huntReturnSeconds = 300;

// --- How they attack ---

// A soldier who sees a player runs forward this far, stops to shoot, then runs again.
RPG_huntBoundDistance = 15;
// A soldier who sees a player this close stands and shoots.
RPG_huntStopDistance = 10;
// Soldiers who do not see a player search within this distance of the last place they know of.
RPG_huntSearchRadius = 25;
