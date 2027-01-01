# Systems Overview

What each system of the mission does, with the numbers that matter in play. Function signatures are in the
[Core Runtime API](runtime-api.md), quest building is in [Quest Authoring](quest-authoring.md), and every setting
is explained in its file in `rpg\config`.

Only lightly tested in single player. The open in-game checks are listed in `AGENTS.md` under "Status and open work".

**Contents:** [Skills and perks](#skills-and-perks) · [Levels and money](#character-progression-and-money) ·
[Persistence and joining](#campaign-persistence-and-joining) · [Quests](#quests) · [Hub and status bar](#campaign-hub-and-status-bar) ·
[Briefing](#briefing-tutorial) · [Medical](#medical) · [Merchants](#merchants-and-equipment-unlocks) · [Homes](#homes) · [Goodwill](#civilian-goodwill) ·
[Civilians](#ambient-civilians-and-interaction-markers) · [Dialogue](#interaction-and-dialogue) · [Enemies](#enemies) ·
[Vehicle spawn points](#vehicle-spawn-points) · [Vehicle cleanup](#vehicle-cleanup) · [Weather](#weather) ·
[Traffic](#ambient-traffic-l_ambidrive) · [Command runner](#command-runner-for-tests)

## Skills and perks

Each rank costs 1 skill point plus the money shown, paid to a teacher NPC. Ranks are learned in order and keep the
perks of the ranks before. Prices are for goodwill 0, see [Civilian goodwill](#civilian-goodwill).

| Skill | Rank 1 | Rank 2 | Rank 3 | Money per rank |
| --- | --- | --- | --- | --- |
| Driving | Drive land vehicles | Gunner, turret and commander seats of land vehicles and boats | Repair any vehicle without a toolkit | 1000 / 1000 / 1000 |
| Pilot | Fly aircraft | Gunner, turret and commander seats of aircraft | Repair any vehicle without a toolkit | 3000 / 1000 / 1000 |
| Drones | Small drones (Darter, Pelican) | Ground drones | All other flying drones | 1500 / 2500 / 4000 |
| Weapons | Rifles | Machine guns, also static ones and static grenade launchers | Sniper rifles and most marksman rifles | 1000 / 1500 / 2000 |
| Explosives | Grenades and underbarrel grenades | Explosive charges and mines | Launchers, mortars and static missile launchers | 1000 / 1500 / 2500 |
| Medic | Revive in 7 s (untrained: 10 s) | Revive in 4 s | Revive in 2 s | 500 / 500 / 500 |
| Air Strike | Small charge, blast about 20 m, hits after 15 s | Same blast, hits after 8 s, shorter cooldown | Guided bomb, blast about 50 m | 3000 / 2000 / 2000 |
| Supply Drop | Crate with magazines for the main weapon and pistol | Crate also has rockets, grenades and explosives | Can drop an unlocked vehicle instead (no planes) | 1500 / 2000 / 3000 |
| Scavenger | Search dead enemies for 10 to 40 credits | Also ammunition for the main weapon and pistol | Also a 5% chance to unlock the enemy's main weapon | 500 / 500 / 500 |
| Negotiator | 20% off at all merchants | Double money from civilian errands | Homes at half price, half the goodwill loss for killing a civilian | 500 / 800 / 4000 |

Two skills have 5 ranks, and every rank adds the same again:

| Skill | Each rank | At rank 5 | Money per rank |
| --- | --- | --- | --- |
| Endurance | 30% more stamina | 150% more, so it lasts 2.5 times as long | 250 / 400 / 600 / 800 / 1000 |
| Strength | 5% less damage taken, 5% faster healing, 20 s more before a downed player dies | 25% less damage, 25% faster healing, 140 s instead of 40 s | 1000 each |

- **No skill needed:** passenger seats, driving a boat, parachutes, pistols, submachine guns, smoke grenades, chemlights.
- **Without the rank**, the player is moved out of the seat, the weapon is switched away and its shots are removed, and
  the drone is disconnected.
- **Air Strike:** "Use Action 2" in Arma's controls menu, up to 2000 m away. Ready again after 3 minutes at rank 1, 90 s from rank 2 on. The jet comes from a random direction.
- **Supply Drop:** "Use Action 3", up to 500 m away, ready again after 5 minutes. A crate costs 500 credits, a vehicle 1500.

Names, ranks and prices are in `teachers.sqf`, effects in `skillEffects.sqf`. Details such as weapon detection for mods
are under [Skill effects](runtime-api.md#skill-effects).

## Character progression and money

- Every 1000 XP is a level, and every level gives 1 skill point. There is no maximum level.
- Quest XP and money go to every online player in full.
- Players send each other money on the Hub's Money page, at any distance.
- XP, level, skill points, money, skills, unlocks and gear belong to a character. Quests, homes and goodwill are shared by
  all players.

## Campaign persistence and joining

The server owns all campaign state. Clients ask it for changes and receive snapshots, also when they join later.

- **Modes:** single player and player-hosted co-op with up to 4 players. Slots without a player stay empty.
- **Characters** are saved per playable slot, by its `RPG_characterId` or else its Eden variable name. A slot with
  neither is not saved.
- **Campaign save:** in the host's profile, 2 seconds after each change and at mission end. It does not hold
  running scripts, the time of day, the weather or spawned vehicles.
- **Arma savegames** restore everything as it was. Loading one also overwrites the campaign save, so a later mission start
  continues from there.
- **Gear** is checked every 10 seconds and saved when it changed. A new character starts with the gear from Eden.
- **Respawn** (multiplayer) takes 5 seconds, at whatever is closest to the place of death: an owned home or an Eden marker named
  `respawn_point_1`, `respawn_point_2` and so on. Players return with the gear from
  the last check. The old body is removed, as is the body of a player who leaves.

## Quests

See [Quest Authoring](quest-authoring.md) for all details.

- A quest is `available`, `active`, `completed`, `failed` or `canceled`, for the whole campaign. The last three are final.
- There is no accepting or declining: a quest is active as soon as someone has told a player about it. Quests that allow it
  can be canceled in the Campaign Hub.
- It can require other quests and a level of campaign progress.
- Its Eden layers spawn at the start, through a trigger or from a script, and are removed 30 seconds after the quest ends.
- [World layers](quest-authoring.md#world-layers) exist without an active quest. They spawn when players come near and
  disappear when they leave. Once cleared, their enemies stay dead for good.
- [Kept objects](quest-authoring.md#kept-objects) stay in the world after the quest.
- After a new mission start, active quests continue with their finished tasks, but their layers spawn new, so dead enemies
  are back. See [Steps and loading](quest-authoring.md#steps-and-loading).
- Quest files are normal code, and the builder cannot tell whether they are safe. Only install quests you trust.

## Campaign Hub and status bar

- The [Campaign Hub](runtime-api.md#campaign-hub) shows the campaign, quests and tasks, character and factions, and
  sends money. It shows skills, but only teachers train them.
- The status bar at the bottom right shows health or downed state, level and XP, skill points and money.
- Notices appear above it for 5 seconds, two at once. Others wait, also while a window or the map is open.
- Everything about quests shows as a large banner to every player, in the upper middle of the screen: a quest that starts, is
  completed (with its rewards), fails or is canceled for 6 seconds, and an objective that is new, changed or ended for 4.
  Banners also appear on top of a conversation, another window or the map. Several follow one another. A new objective joins
  the banner of its new quest or of the objective before it, and the end of a quest replaces the banners about its objectives.
  The sounds of banners, level-ups and notices do not play over each other.

## Briefing tutorial

The Briefing on the map screen has short pages for new players, with pictures. Texts are in `fn_addBriefing.sqf`,
pictures (1024 x 512) in `rpg\ui\images\briefing`. Change them when a rule they explain changes.

## Medical

- **Damage:** bullets and other non-explosive hits do 11% of Arma's damage, at most 35% of full health per hit.
  Explosions do 25%, at most 60%. Strength lowers this further.
- **Downed:** at 90% damage, or after a fall, crash or vehicle explosion that would kill in Arma. Nothing kills a player
  outright, only the timer does: 40 s, plus 20 s per Strength rank. It keeps running during a revive.
- **Revive:** a teammate within 3 m holds the revive action. Downed players can revive themselves only when no other
  player is up, so always in single player. Neither needs an item. Both take 10 s without the Medic skill and bring the player back at 50% health.
- **Healing:** after 10 s without damage, 5% every 5 s, more with Strength.
- A player downed in a vehicle is moved out once it is wrecked or stands on the ground.

See [Vanilla medical baseline](runtime-api.md#vanilla-medical-baseline).

## Merchants and equipment unlocks

- Merchants and teachers are not on the map at first. Once any player has talked to one, a marker shows the place to all
  players, for the rest of the campaign.
- An NPC can have a short introduction about themselves (`RPG_fnc_npcIntroduction`). It is said once in a campaign, before the
  options of the first conversation, and everyone can read it.
- Buying an item unlocks it for that player, for good. Unlocked gear and vehicles are then free at the terminals of owned
  [homes](#homes). Map, compass, watch and radio are unlocked from the start.
- The merchant window sorts by category and price, and lists attachments that fit an equipped weapon first. Like the
  home terminals, it updates at once when the player's balance changes.
- Civilian merchants follow [civilian goodwill](#civilian-goodwill), all others have fixed prices. The Negotiator skill
  works at all of them.
- The goods are in `rpg\config\merchants.sqf`, without duplicates that differ only in color.

**No looting:** the inventory does not open next to a dead person, and nothing can be taken from bodies. Players step away
from a body to open their own inventory. Crates, vehicles and the Scavenger skill work normally.

## Homes

- One player pays, then the home belongs to everyone: terminals, beds, and a map marker for free fast travel by left click.
  Fast travel does not work while downed or in a vehicle. Homes cannot be sold.
- **Gear terminal:** equips the player's unlocked gear for free. The contents of old clothing move to the new one, and
  magazines that no equipped weapon can use are removed, except grenades and explosives. Attachments go on the weapon in hand.
- **Ammo terminal:** sells magazines for the equipped weapons, grenades and explosives, each piece for money. A red lock
  marks what the player lacks the skill for; it can still be bought.
- **Vehicle terminal:** spawns an unlocked vehicle for free at the marker `<homeId>_vehiclespawn`. A wreck or an empty
  vehicle from a terminal or supply drop on that spot is replaced; anything else blocks it.
- **Beds:** skip the time to 8 AM, 4 PM or midnight for everyone and pick new weather.

Eden setup is under [Homes](runtime-api.md#homes).

## Civilian goodwill

One value for the whole campaign, from -100 to 100, starting at 0. It is the faction reputation `"civilians"`.

| Event | Change |
| --- | --- |
| Civilian errand completed | +5, +10 for a fair solution in a dispute, 0 for a selfish ending or late medicine |
| Civilian killed by a player, on foot or from a vehicle | -5, or -2.5 with Negotiator rank 3 |

It changes the prices of civilian merchants and of all skill training: 25% lower at 100, 25% higher at -100. Homes and
ammunition are not affected. Enemies in civilian clothes do not count as civilians. Other faction reputations are saved and
shown, but have no effect yet.

## Ambient civilians and interaction markers

Up to 20 civilians, shared by all players, live near buildings within 300 m of players. They spawn out of sight or far
enough away, ahead of a moving player, and are removed beyond 450 m. About half walk between houses, the others stand.

- **Errands:** 20% of the standing civilians offer one of eleven kinds: donate money, deliver a message, find a lost bag, check a
  place, find a relative in another town, find out which neighbour did it, settle a dispute, escort someone, deliver medicine in time,
  dig up a suitcase with a metal detector or bring a car home. Some can also end dishonestly, for more money and no goodwill.
  Rewards are under [Runtime civilian quests](runtime-api.md#runtime-civilian-quests). Each civilian gives only one.
  An errand belongs to all players, any player can cancel it at the giver, and it fails if the giver dies. Active errands
  are lost at a new mission start.
- **Tips:** 30% of those who would offer an errand tell the players about an enemy place instead, as long as there is an open
  quest with [`simpleKillQuest`](quest-authoring.md#world-layers). That starts the quest and marks the place on the map.
- **No-spawn areas:** an Eden area marker named `civ_block_1`, `civ_block_2` and so on keeps civilians, errands and
  traffic spawns out. Walking and driving through is still possible.
- **Yellow spheres** float above everything a player can interact with. Above merchants and teachers they are purple while
  these have nothing new to say, only goods or training. Spheres come and go with the interaction options,
  so no code places them.

## Interaction and dialogue

- Interactions are short hold actions within 3 m. An object with several options opens a menu.
- NPCs have dialogue topics. The player who talks gets the conversation window, the others get subtitles and the voice.
  Player and NPC are protected and stay in place, and the talk ends through an answer, not with Esc.
- Ambient lines and speeches have no conversation: nearby players hear them and read them in the chat log.

See [Interaction system](runtime-api.md#interaction-system) and [Dialogue system](runtime-api.md#dialogue-system).

## Enemies

- Groups far from all players are frozen to save performance, except aircraft, drones and traffic. See
  [Dynamic simulation](quest-authoring.md#dynamic-simulation).
- A group that sees a player within 100 m or is shot at from up to 250 m leaves its post and hunts them, then returns.
  Other groups are not alerted. See [Hunting enemies](quest-authoring.md#hunting-enemies).

## Vehicle spawn points

Each [spawn point](runtime-api.md#vehicle-spawn-points) keeps one empty vehicle ready, picked at random from its list.
Once a minute it gets a new one if no vehicle is within 7 m.

## Vehicle cleanup

There is no general cleanup. Each source has its own rule:

| Vehicles from | Are removed |
| --- | --- |
| Vehicle spawn points | when nobody is on board, no player is within 100 m, and they are destroyed or more than 7 m from their spot |
| Home terminals and supply drops | when they are empty or destroyed on a home's vehicle spot and that home spawns another; anywhere else they stay |
| Quest layers | 30 seconds after the quest ends, wherever they are |
| World layers | with the layer; one driven more than 100 m away, without AI crew, stays |
| Any layer, with `RPG_keepAfterQuest` | never |
| Ambient traffic | when stuck, left by the driver, destroyed, or far from all players |

A wreck of any origin on a home's vehicle spot is removed by the next spawn there. Vehicles that quest scripts create
themselves need their own cleanup.

## Weather

The mission starts with the Eden weather. Every hour it changes over 5 minutes to new random clouds, rain and wind: half
the time fair, half the time moody, and only moody weather can bring rain. Sleeping sets new weather at once and restarts
the hour. Rain and wind need Manual Override in Eden's environment attributes, or the engine may override them.

## Ambient traffic (L_ambiDrive)

Up to 25 civilian cars drive 500 to 1500 m around players, farther away when players are high up. Players cannot enter them,
and they carry nothing. The script is by
[LAxemann](https://github.com/LAxemann/L_ambiDrive) and independent of the RPG systems. Settings are in
`L_ambiDrive\config.sqf`. To remove it, delete its `#include` line in `initServer.sqf` and the folder.

Its code is changed in this mission, so do not replace the folder with a fresh copy:

- Crashes do no damage; bullets and explosions still do.
- Cars spawn at least 50 m from the last 8 spawn spots and 15 m from other vehicles.
- Stuck cars are removed after 20 seconds, abandoned ones and wrecks after 60.
- Drivers stay in the group they are created in, because safe behaviour is stored in the group.
- Destinations are never inside a `civ_block` area.

## Command runner (for tests)

Lets Claude run SQF in the running game and read the results and script errors in Arma's log. It is off at every mission
start. The host switches it on with `call RPG_fnc_startCommandRunner` in the debug console, until the mission ends. It runs
only on the host's machine, and other players cannot switch it on or send commands. Tested in single player. Details are in the
[Core Runtime API](runtime-api.md#command-runner).
