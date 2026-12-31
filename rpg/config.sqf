// Loads all settings of the mission. The server (initServer.sqf) and every player
// (initPlayerLocal.sqf) run this file at the start. Change values in the files below.

// Interactions, dialogue, saving, levels, world layers, vehicle spawn points.
#include "config\general.sqf"
// Damage, downed time, revive, healing.
#include "config\medical.sqf"
// When enemies hunt a player, how far they follow and when they give up.
#include "config\enemies.sqf"
// What a skill rank does: fatigue, Strength bonuses, weapon and drone rules, air strikes,
// supply drops, searching bodies, better prices.
#include "config\skillEffects.sqf"
// Which skills exist, their names and training prices.
#include "config\teachers.sqf"
// Ambient civilians and the small jobs they offer.
#include "config\civilians.sqf"
// Homes, beds and the ammunition terminal.
#include "config\homes.sqf"
// Clouds, rain and wind.
#include "config\weather.sqf"
// Merchant categories, goods and prices.
#include "config\merchants.sqf"
