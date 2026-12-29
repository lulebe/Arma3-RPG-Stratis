// Weather during play. Every interval it slowly changes to new random values; sleeping restarts
// the interval. Loaded by rpg\config.sqf. Times are in seconds, chances from 0 to 1.
// Fog and the weather chances of beds are in homes.sqf.

// Time between two weather changes.
RPG_weatherIntervalSeconds = 3600;
// Time a change takes. Short on purpose: visible clouds lag well behind the set transition time.
RPG_weatherTransitionSeconds = 300;

// Clouds are [minimum, maximum] of 0 (blue sky) to 1 (storm). Weather is either fair or moody, and
// only moody weather can bring rain.

// Clouds in fair weather.
RPG_weatherFairOvercast = [0, 0.5];
// Clouds in moody weather without rain.
RPG_weatherMoodyOvercast = [0.65, 0.85];
// Clouds in moody weather with rain.
RPG_weatherRainOvercast = [0.85, 1];
// Chance of moody weather at each change. Beds have their own chance in RPG_sleepOptions.
RPG_weatherMoodyChance = 0.5;
// Chance that moody weather brings rain.
RPG_weatherRainChance = 0.4;
// During play, rain waits until the clouds have grown to this value (the engine needs about 0.7).
RPG_weatherRainStartOvercast = 0.8;
// Heaviest possible rain, from 0 to 1.
RPG_weatherRainMax = 0.6;
// Strongest possible wind, in metres per second.
RPG_weatherWindMax = 6;
