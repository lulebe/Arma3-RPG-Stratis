# RPG Mission Systems

**Status:** Implemented foundations and known gaps. This document distinguishes
working framework code from proposed systems that still need implementation or
in-game validation.

## Goals and authority model

The campaign is one continuous Arma mission. Eden-authored quests are content
packages that the main mission runs from `quests\<id>\`; they are not sub-missions
loaded at runtime. The server is authoritative for campaign quest state,
character records, tasks, journal entries, faction reputation, and transactions.
Clients receive snapshots for presentation.

Single-player uses the same server-side rules. Client requests must go through
allowlisted remote-execution entry points; do not make a client authoritative
for campaign state, money, rewards, or quest completion.

## Implemented foundation

### Campaign persistence and joining

- Server state is saved to `missionProfileNamespace` as a versioned snapshot
  (`RPG_stateSchemaVersion`, currently 9), with a debounced save after changes
  and a save on mission end.
- A joining player receives a fresh state snapshot. The quest-start request is
  not queued for JIP; the current state is sent instead.
- Character data is keyed by a stable character ID, not the client owner ID.
  Set `RPG_characterId` on each playable unit or give the unit a stable Eden
  Variable Name. If neither exists, durable character data cannot be assigned.
- The save is local to the host/server profile. There is no full serialization of live
  script stacks and arbitrary quest variables.
- The client requests its character data from `initPlayerLocal.sqf`.
  `initPlayerServer.sqf` is not used, because the engine never runs it for joining
  players while `CfgRemoteExec` is a whitelist.
- Supported modes are single player and player-hosted co-op with up to 4 players.
  Slots without a player stay empty: `disabledAI` in `description.ext` does this in
  multiplayer, and `initServer.sqf` deletes the other slots in single player. When a player
  leaves, the server removes their body.
  In multiplayer, dead players respawn after 5 seconds at `respawn_guerrila`
  markers, or at their start position when there are none (`description.ext`).
- Each player's gear is part of their character record: clothing, weapons with attachments and loaded
  magazines, and everything in the uniform, vest and backpack. `RPG_fnc_initPlayerGear` puts it on when
  the player joins, then checks every `RPG_gearCheckSeconds` (10) for changes and sends them to the
  server, which saves them. A new character keeps the gear from the Eden editor.
- A respawned player gets back the gear they had when they died, as of the last check. The server removes
  the old body and the weapons it dropped, so that the gear does not exist twice. A player without a
  First Aid Kit gets one.
- Loading an Arma savegame restores the campaign of that moment, because all campaign state is
  part of the saved world. `RPG_fnc_onSavegameLoaded` then overwrites the campaign save with it, so
  a later fresh mission start continues from the loaded state. It also repairs the map handlers,
  task links and the downed countdown.
- Savegame restore, hosted multiplayer, and JIP still need validation in Arma. The
  engine's savegame restore behavior must not be assumed to be identical to JIP.

### Quest lifecycle and asset management

Quest state is campaign-global: `available`, `active`, `completed`, `failed`,
or `canceled`. For authored quests the last three are final: they are saved and
the quest can never be offered or started again. Declining an offer or canceling
an active quest from the Campaign Hub both record `canceled`, without failure UI.
A declined offer removes the layers that `init.sqf` spawned for it; world layers and kept objects stay in the world.
Start requests check prerequisites, campaign progress and the current state. Completion applies the configured progress reward and
awards configured XP and money to every online player with a stable character
ID. This is fixed behavior and cannot be changed per quest.

Quest-author-created NPCs or objects can be attached to one or more specific
quests with `RPG_fnc_registerQuestGiver`, `RPG_fnc_addQuestOfferTopic` or
`RPG_fnc_addQuestDialogueTopic`. These are explicit helpers: they do not search
for or offer every available quest. The quest author chooses the source and
quest ID and adds/removes the topic from quest code. When a quest is canceled or fails, `RPG_fnc_removeQuestTopics`
removes all its topics.

The sphere is automatic for quest-specific dialogue. It appears while at least one
offer or in-progress/final quest topic is registered and removes it as soon as
that topic is removed. The offered quest and all quest
dialogue therefore share the same player-facing marker behavior.

The builder creates a registry from each quest manifest. Runtime spawn sets are
executed on the server and tracked by quest and set ID. Failed and completed quests
clean up their tracked objects, groups, triggers, logics, and markers, except
[kept objects](quest-authoring.md#kept-objects). A failed
quest also clears its checkpoint and cannot be restarted (reload a savegame).

World layers (spawn sets with `"world": true`) exist without an active quest. One server loop
(`RPG_fnc_updateWorldSets`, every `RPG_worldTickSeconds`) spawns them when a copy of their Eden
trigger is active, removes them after everyone has left, and records in `RPG_questSpawnSetStates` when all enemies are dead
(`"cleared"`, saved with the campaign). They use the same set keys as other layers, so a quest
that starts later takes over what is already there. `completeOnClear` quests start from this loop when
the trigger copy of one of their world layers is active, and complete from it when all are cleared. Killed units and taken vehicles are remembered per layer
in `RPG_worldSetLosses`, which is not part of the campaign save. See "World layers" in
`quest-authoring.md`.

`RPG_fnc_spawnQuestSet` works while a quest is available or active, so `init.sqf` can spawn what is needed before the start,
at every mission start. The end of the quest removes it. See "Before the quest starts" in `quest-authoring.md`.

When a quest ends, `RPG_fnc_cleanupEndedQuest` waits `RPG_questCleanupDelay` (30 seconds) before it removes the layers, so
that nothing vanishes in front of the players at that moment.

Objects with `RPG_keepAfterQuest` in their init field stay when their layer is removed. `RPG_fnc_spawnQuestSet`
records them in `RPG_keptQuestObjects`, `RPG_fnc_cleanupQuest` skips them, and the campaign save stores their
Eden IDs. At a mission start `RPG_fnc_restoreKeptObjects` spawns their layers and removes the rest at once, for ended
quests before `init.sqf` and for all others after the running quests are back.
When a layer spawns again, its new objects replace the kept ones. See "Kept objects" in `quest-authoring.md`.

The same loop turns on Arma's dynamic simulation for every AI group
(`RPG_fnc_updateDynamicSimulation`), so groups far from all players are frozen. Aircraft, drones and
`L_ambiDrive` traffic are left out: aircraft would stop in the air, and traffic spawns 500 m or more
away and deletes cars that do not move. Agents (merchants, ambient civilians) have no group, so the
engine cannot freeze them this way.

The loop also makes enemy groups hunt players (`RPG_fnc_updateHunting`). Three event handlers on each enemy
soldier (`Hit`, `Killed`, `Suppressed`) report attacks by players, and `targetKnowledge` tells which soldier has
seen a player themselves. During a hunt the group is set to `AWARE`, fire at will and full speed, may not flee,
and its soldiers ignore cover and suppression. `RPG_fnc_endHunt` restores the settings, except fleeing and
`AWARE`. See "Hunting enemies" in `quest-authoring.md`.

Persistence is intentionally not a promise to restore every AI's exact
behavior or every object's runtime state. On generic resume, the framework
recreates the start sets and previously spawned trigger sets. This can reset
NPCs, props, and combat. An optional quest `resume.sqf` can rebuild a more exact
checkpoint, but the author must make that script idempotent and ensure it
recreates needed triggers/assets. Checkpoint values should be simple serializable
data; deep type/size validation is not yet implemented.

Downloaded SQF is executable code, not sandboxed content. The builder validates
structure and references but cannot establish that a package is safe. Review
and trust quest sources before installing them.

### Tasks, journal, and campaign hub

The server stores task and journal records and includes APIs to set/remove
tasks and add/remove journal entries. Task records are projected into local
Arma simple tasks and rebuilt from snapshots; `RPG_fnc_syncTaskPresentation` touches only
changed tasks and shows the notices. Quest tasks are stored as `task:<questId>:<taskId>`
and changed through the functions under "Tasks" in `quest-authoring.md`. Tasks of a completed
quest are removed about 10 seconds after completion; those of a failed or canceled quest stay
in the logbook until the next mission start. The Campaign Hub has an
overview of the whole campaign and character, pages for quests/tasks, character, factions and
journal, and a Money page for sending money to other players. The
status bar in the bottom right corner displays health/downed status, First Aid Kits, level with XP
progress, skill points and funds. Notices appear above it for `RPG_noticeSeconds`: level-ups,
objectives, results of purchases and training, received money, missing training. Two fit at once, more
wait for their turn, and all wait while a window or the map is open. These displays are
client-side projections of local health/inventory and the latest server
snapshot; they do not own campaign state.

The hub displays skill ranks but does not spend skill points; configured
teacher NPCs handle training through a dialogue path. Merchants and home terminals
open their own windows, see [Merchants](#merchants-and-equipment-unlocks) and
[Homes](#homes).
In-game dialog layout and task deletion/reconstruction still need testing.

### Character progression and money

Character records currently hold XP, level, skill points, money, skill ranks and gear.
Server-side primitives award XP/money, transfer money, and purchase a skill rank.
`RPG_fnc_addMoney`
and `RPG_fnc_removeMoney` are called on the server with a character ID; they apply
the change, broadcast the updated state, and queue persistence.

The skill page displays skill ranks but does not spend skill points. Configured
teacher NPCs offer a "learn a skill" dialogue topic listing only the next learnable
rank of each skill, with skill-point and money prices (`RPG_skillCosts`, changed by civilian goodwill); the server
checks the character, points and money before training.
Driving (land vehicles) and piloting (aircraft) rank 1 gate driver seats. Anyone can drive a boat;
rank 2 gates turret/gunner/commander seats, and rank 3 in either line grants vehicle-repair capability
through Arma's engineer trait. Endurance reduces fatigue gained by 10% per rank;
Strength reduces damage taken by 5% and increases health regeneration by 5% per rank,
and extends the downed time.
Weapons ranks 1-3 permit rifles, machine guns and sniper rifles. Explosives ranks 1-3 permit
grenades, charges and mines, and launchers. Both are enforced on the local player, including when firing from a passenger seat. Unauthorized vehicle
seats are exited immediately; switching to one inside the vehicle returns the player
to a passenger seat. Parachutes, passenger seats, pistols and submachine guns need no
skill. Static weapons need Weapons rank 2 (machine guns) or Explosives rank 3 (mortars, missile
launchers) instead of Driving, and underbarrel grenades need Explosives rank 1. Drones ranks 1-3 permit small backpack drones,
ground drones and large aerial drones; others are disconnected. Restricted
weapons are switched away from and denied shots are suppressed. Medical rank
shortens revive duration. Air Strike lets the player bomb the spot they look at with a custom
key: the client finds the target and keeps the cooldown, the server flies a harmless jet over it
and sets off the charge of the player's rank. Supply Drop works the same way: the client picks the landing
spot, the server takes the money and steers the parachute. Scavenger lets players search dead enemies for money,
ammunition and weapon unlocks. Negotiator improves merchant prices, errand pay and home prices for that player.
See "Skill effects" in `runtime-api.md`.

Weapon category detection uses Arma weapon type and common class-name prefixes;
mission authors can override nonstandard classes in `RPG_weaponSkillOverrides`.
Skill purchasing is validated on the server against the requesting player's
character ID.

Players send each other money on the Hub's Money page, at any distance.
The server takes the sender from the machine that made the request and checks the
amount and balance, so a client cannot send another player's money or a negative amount.

### Factions, world state, and medical

Faction reputation is persisted and synchronized as data. Only civilian reputation has
an effect, see [Civilian goodwill](#civilian-goodwill); nothing drives hostility,
patrols, or quest availability yet.
For what removes vehicles, see [Vehicle cleanup](#vehicle-cleanup).

The medical layer targets vanilla Arma only. Non-explosive damage is scaled to
11% with per-hitpoint increments capped at 0.35; explosive ammo is scaled to
25% and capped at 0.6 per increment. When damage would cross the 0.9 downed
threshold, or a fall, crash or vehicle explosion would be lethal in Arma, that damage is rejected and
further damage is blocked while the player is down. Damage never kills a player
outright: bullets, explosions, falls, crashes and exploding vehicles all lead to
the revivable downed state, and only the bleedout timer ends in death. Players
downed in a vehicle are moved out once it is wrecked or stopped on the ground.
The handler classifies ammo using `CfgAmmo`
explosive/indirect-damage properties. These values aim to make small-arms fire
less lethal while keeping nearby shell blasts survivable; actual results still
depend on ammo definitions and Arma's damage events and need in-game tuning.
Downed players remain alive for `RPG_downedDurationSeconds` plus
`RPG_downedDurationIncreasePerStrengthRank * Strength rank` seconds. Another player can revive them
within 3 metres by consuming a First Aid Kit.
The revive hold action duration is
`RPG_reviveBaseSeconds * (0.5 ^ medicalRank)`, with
`RPG_reviveMinimumSeconds` as the minimum. Hold completion revives immediately;
the independent bleedout timer continues during the hold. A revive restores the
player at 95% damage. If no capable teammate is within 3 metres, the downed
player can self-revive with their own consumed First Aid Kit. If not revived
before the Strength-scaled timer expires, the player dies.

Health regenerates after 10 seconds without taking damage: 5% damage
reduction every 5 seconds, increased by 5% of that amount per Strength rank. These values are configurable in
`rpg\config\medical.sqf` and `rpg\config\skillEffects.sqf` (Strength). This is a first implementation;
especially verify `HandleDamage` behavior, locality, item consumption,
unconscious-state replication, respawn, and bleedout on hosted
servers. Endurance and Strength tuning and vehicle/weapon skill gates are
implemented but likewise need in-game validation.

### Merchants and equipment unlocks

Merchants are regular units or agents registered through
`RPG_fnc_registerMerchant`. Agents exported from Eden go in `agents.sqf`, which the
server runs at every start (see "NPCs as agents" in `runtime-api.md`). Eden init code supplies category IDs and an optional
display name. Vehicle categories register a "Buy vehicles" dialogue topic;
gear categories register "Buy gear".

The purchase catalog is a curated set of civilian, INDEPENDENT, military and
weapon classes from `rpg\config\merchants.sqf`. The compact merchant dialog shows category
filters, item names, prices and config pictures. It is sorted by category, then by
price from cheapest to most expensive, and marks what is already unlocked. The buy button is disabled
for unlocked items and for items the player cannot afford. Purchasing an item spends the
buyer's credits and unlocks the item for that player only. Unlocks are saved per character
with the campaign, like skills and money. Once unlocked, items are free to take from the terminals of owned
homes, with no cost per use.

Civilian merchants change their prices with civilian goodwill (see below). Independent
faction and military merchants use base catalog prices. The Negotiator skill lowers the prices of all merchants.

### Civilian goodwill

Civilian goodwill is the faction reputation `"civilians"`. It is one value for the whole
campaign, from -100 to 100, and starts at 0. It is saved, and the Factions page of the
Campaign Hub shows it after the first change.

| Event | Change | Setting in `civilians.sqf` |
| --- | --- | --- |
| A civilian errand is completed | +5 | `RPG_civilianQuestReputation` |
| A player kills a civilian, on foot or from a vehicle | -5, or -2.5 with Negotiator rank 3 | `RPG_civilianReputationPenalty` |

Quest code can set the value with `RPG_fnc_setFactionReputation`.

Its only effect is on the prices of civilian merchants and of skill training: up to 25% lower at 100 and up to 25%
higher at -100 (`RPG_civilianDiscountMax`). It does not change the
prices of homes and home ammunition. Training follows it at every teacher. A merchant counts as civilian by the fourth argument of
`RPG_fnc_registerMerchant`, or else by its side or class.

A killed unit counts as civilian when it is an ambient civilian or its group is on the civilian
side. Agents have no group, so their class decides. Enemies in civilian clothes do not count.

### Homes

One Eden Game Logic initializes a purchasable home:

```sqf
[this, "home_alpha", "Alpha Home", 5000] call RPG_fnc_registerHome;
```

The logic position and supplied ID define the home.
Default terminal variable names are `<id>_vehicles`, `<id>_gear`, and
`<id>_ammo`; explicit terminal names can also be passed to
`RPG_fnc_registerHome`.

Objects for the vehicle, gear and ammunition terminals call
`RPG_fnc_registerHomeTerminal` with the home ID and terminal type.
Their interaction appears only after the shared home is purchased.
All three open the `RPG_HomeTerminal` dialog on the player's machine. The home is shared, but
the gear and vehicle terminals offer each player only what that player has unlocked:

- **Gear:** equips unlocked gear for free, locally on the client. The item replaces what
  is in its slot. New clothing keeps the contents of the old one; what does not fit is
  laid on the ground. After a weapon change, magazines that no equipped weapon can use
  are removed, except grenades, explosives and items without ammunition.
  Attachments go on the weapon in the player's hands. The list marks the ones that do not fit it,
  and none can be attached while the player holds no weapon. An attachment that gets replaced
  goes to the inventory, or to the ground if there is no room. If the player has unlocked it, it
  is removed instead, because the terminal gives it out for free. A new weapon does not take over
  the attachments of the old one.
- **Ammo:** sells single magazines for the equipped weapons, grenades and explosives. The
  server takes the money, then the client adds the item to its inventory.
- **Vehicles:** the server spawns an unlocked vehicle for free on the Eden marker
  `<id>_vehiclespawn`, with the marker's direction and empty cargo. Wrecks and empty
  vehicles from the terminal on that spot are deleted; anything else there blocks the spawn.
  Spawned vehicles are not saved with the campaign.

Beds use the same registration with the type `bed`, but offer sleep times instead of the
dialog. Sleeping blacks out all screens, skips the time and randomizes the weather for
everyone. The time of day and weather are not saved with the campaign. See "Beds" in
`runtime-api.md`.

Purchasable homes use a 2 m `Sign_Sphere200cm_F` blue sphere and, within
`RPG_homePurchaseRadius` (12 m, height ignored), a player scroll-wheel action that opens the purchase
window. The server does not check the distance again. The
price is shown in the action label and by a nearby 3D label at 8 m, displayed
only within `RPG_homeDrawDistance` (100 m).

The buyer pays the whole price, which is lower with Negotiator rank 3, and the home then belongs to the whole campaign: every player can
use its terminals and beds. Its sphere turns green and its label shows only the name. Purchase
state is persisted and synchronized by JIP snapshots. Homes cannot be sold.

Owned homes become visible map markers. A left click on one on the open map moves the player there
at once, free of charge and without confirmation. The server refuses fast travel while the player
is downed or in any vehicle seat.

### Weather

The mission starts with the Eden weather. Every `RPG_weatherIntervalSeconds` (1 hour) one server
loop (`RPG_fnc_startWeatherCycle`) picks new random clouds, rain and wind
(`RPG_fnc_pickWeather`) and moves to them over `RPG_weatherTransitionSeconds` (5 minutes).
Weather is either fair or moody, and only moody weather can bring rain. Visible clouds need much
longer than the set time, so rain starts only once `overcast` reaches
`RPG_weatherRainStartOvercast`, and fades out before the next change. Sleeping sets new weather
at once and restarts the interval. It skips back a day and forward again, because clouds only
reliably follow a change that runs during skipped time. Rain and wind need Manual Override in
Eden's environment attributes; otherwise the engine may override them.

### Vehicle spawn points

Eden Game Logics that call `RPG_fnc_registerVehicleSpawn` keep one vehicle available each,
picked at random from their class list. A single server loop (`RPG_fnc_initVehicleSpawns`)
runs at mission start and every `RPG_vehicleSpawnTickSeconds` (60):

- Vehicles from spawn points are deleted when nobody alive is on board, no player is closer than
  `RPG_vehicleKeepDistance` (100 m), and they are destroyed or more than `RPG_vehicleSpawnRadius`
  (7 m) from their own spawn point. There is no extra waiting time. Drones count as empty when
  no player is connected to them.
- A spawn point with no vehicle within that radius then gets a new one, with empty cargo.

Vehicles from quests, homes or other scripts are never deleted by this loop, but they block a
spawn point they are parked on. Spawned vehicles are not saved with the campaign. The normal
seat skills apply; driving a boat needs none.

### Vehicle cleanup

There is no general cleanup. Each source of vehicles has its own rule:

| Vehicles from | Are removed |
| --- | --- |
| Vehicle spawn points | by the loop above, when empty, far from players, and destroyed or away from their spot |
| Home terminals | when the same home spawns another vehicle and they stand on its spot, empty or destroyed; anywhere else they stay |
| Quest layers | 30 seconds after the quest ends, wherever they are |
| Quest and world layers, with `RPG_keepAfterQuest` | never, see [Kept objects](quest-authoring.md#kept-objects) |
| World layers | with the layer, after the players have left; one driven more than 100 m away, without AI crew, stays |
| Ambient traffic | when stuck, left by the driver, destroyed, or far from all players |

A wreck of any origin on a home's vehicle spot is also removed by the next spawn there. Vehicles
that quest scripts create themselves need their own cleanup.

### Interaction system

Each target has an Arma hold action (`BIS_fnc_holdActionAdd`, held for `RPG_interactHoldSeconds`, 0.25 s) within
`RPG_interactDistance` (3 m). Options are a public object variable
(`RPG_interactions`: `[[optionId, label], ...]`), set on the server by
`RPG_fnc_addInteractionOption`. One option uses its label; several open a list
menu. Every option runs a server-side handler `[object, player, args]` through
`RPG_fnc_requestInteraction` (the args let e.g. a document carry its quest ID). All
requests are revalidated on the server. See
`runtime-api.md`. Replaces the old scroll-menu actions.

### Dialogue system

NPCs get dialogue **topics** (`RPG_fnc_addDialogueTopic`); an "Interact" interaction opens
a topic menu, and each topic's handler is a scheduled server script using
`RPG_fnc_dialogueSay` (line with optional voice file) and `RPG_fnc_dialogueAsk`
(answer choices), ending with `RPG_fnc_endDialogue` or by returning to the menu.
Server state per conversation is a session hashmap stored on the NPC and player
(`RPG_dialogueSession`, server-local); the server broadcasts UI events
(`RPG_fnc_dialogueClientEvent`): the initiating player gets the `RPG_DialogueMenu`
dialog (idd 8470), everyone else gets a subtitle on the HUD (text idc 9120) and
hears voice lines (`playSound3D` of files in `quests\<quest>\audio\`).
Player and NPC are made invincible/captive and the NPC frozen
(`RPG_fnc_protectDialogueUnit`, locality-aware, restores the prior state). The NPC turns to the player with
`RPG_fnc_faceDialoguePlayer`, and back when the player has walked away; a
watchdog cancels conversations whose NPC/player vanished or died. The player is held in place and has no force-cancel key; leaving is a dialogue option (`RPG_fnc_dialogueEndOption`). Skill teaching
(`dialogueSkillTraining`) and quest offers (`dialogueQuestOffer`) are prebuilt
topic handlers. Topics are runtime-only and re-registered from quest `init.sqf`.
See `runtime-api.md`.

**Ambient dialogue** has no conversation: `RPG_fnc_ambientSay` sends a line to the players near the
speaker, who get it with `systemChat` and `playSound3D`. One server loop
(`RPG_fnc_initAmbientDialogue`) checks every second which speakers registered with
`RPG_fnc_registerAmbientDialogue` have a player near and are due for a line. The same loop starts the
speeches of `RPG_fnc_registerAmbientSpeech`; a running speech has its own thread until it is over.

For every line of both kinds, `RPG_fnc_animateTalking` runs on all machines: each one moves the speaker's
lips (`setRandomLip` has only a local effect), and the one where the speaker is local plays the gestures.

### Ambient civilians and interaction markers

The server keeps a small population of ambient civilians around players
(`RPG_fnc_initCivilians`, started from `initServer.sqf`; settings live in
`rpg\config\civilians.sqf`).

- Distances are measured from a point ahead of a moving player
  (`RPG_civilianLookAheadSeconds`, `RPG_fnc_getCivilianCenters`), so a town fills
  before a driver arrives and civilians behind are removed sooner.
- Every `RPG_civilianTickSeconds` the server removes civilians farther than
  `RPG_civilianDespawnDistance` from every such point.
- Every `RPG_civilianSpawnTickSeconds` `RPG_fnc_populateCivilians` spawns around the
  player with the fewest civilians: up to `RPG_civilianSpawnBurst` at once while fewer
  than half of the wanted number are there, otherwise one. The wanted number is
  `RPG_civilianPerBuilding` per building in range, up to `RPG_civilianMaxCount`. If that
  limit is reached, civilians outside every player's spawn range are removed to make room.
  The limit is shared by all players.
- Spawn spots are within `RPG_civilianBuildingDistance` of a building's outside,
  preferably beside a road, up to `RPG_civilianSpawnMaxDistance` from the point ahead and
  at least `RPG_civilianSpawnMinDistance` from every player. Closer than
  `RPG_civilianSpawnHiddenDistance` they must be out of sight. Candidates inside the building footprint or on the road are
  rejected; road candidates are offset perpendicular to the road segment.
- **No-spawn areas:** place a rectangle or ellipse area marker in Eden and start its
  variable name with `civ_block` (`civ_block_1`, `civ_block_2`, ...). Civilians do not
  spawn there or pick it as a walking target, though a path may cross it. Civilian quests
  do not use positions there. `L_ambiDrive` spawns no traffic there and picks no destination
  there, but its cars may drive through. The markers are read at mission start and hidden on the map.
- About `RPG_civilianWanderChance` (50%) walk between nearby houses, pause
  8-40 s at each, then pick a new one. A single server loop drives all of them
  (no thread per civilian). The rest stand facing the street.
- Civilians are lightweight agents (no group) set to careless and forced to
  walk, with targeting, cover, suppression, FSM and aiming AI disabled, so they
  ignore combat. They are unarmed and can still be killed.
- A fraction (`RPG_civilianQuestChance`) of the standing civilians are flagged as quest sources
  (`RPG_civilianOffersQuest`) and get a yellow floating sphere
  (`RPG_interactionMarkerColor`). Civilians are deliberately **not** connected to
  manifest-authored quests: they never offer them. The flag registers an "Interact"
  interaction and an "Ask for work" dialogue topic. Set `RPG_civilianQuestChance = 0`
  to hide civilian quest markers.
- **Runtime quest families:** the generator chooses between four small, local
  families: donating a configured amount, delivering a message to another
  civilian, finding a dropped suitcase and returning it, or checking a marked
  spot near a house. Scout locations use a 12 m server trigger and a visible yellow
  sphere instead of an interaction hold action. "Runtime civilian quests" in
  `runtime-api.md` describes each family. Each accepted quest uses the normal quest-state, task, reward,
  journal and faction-reputation APIs. Every successful family grants
  `RPG_civilianQuestReputation` civilian goodwill and the configured XP/money
  reward. It creates at most a target civilian,
  suitcase or visible interaction target and uses no Eden spawn set or authored
  quest dependency.
- **Persistence:** accepting a civilian quest calls `RPG_fnc_persistCivilian`,
  keeping the giver in place until completion, cancellation or failure calls
  `RPG_fnc_endCivilianPersistence`. Accepting removes the civilian's ambient
  "Ask for work" topic, and the civilian maintenance loop restores it immediately
  after the quest ends. Completion or cancellation removes the persistent giver
  state and generic interaction immediately. The giver then starts to wander.
- **Shared campaign and cancellation:** civilian quest state is campaign-global,
  not owned by the player who accepted it. Any player can open the persistent
  giver and use "Cancel this errand"; cancellation deletes the quest-state,
  active task, checkpoints, target interactions/dialogue, marker, runtime
  target object, runtime definition and tracked assets for the quest.
- Runtime civilian quest assets are not reconstructed after load. Active runtime
  IDs are removed with their checkpoints/tasks, and the civilian population
  remains world-state based. The giver can offer a new quest immediately.
- A civilian that dies is deleted within `RPG_civilianTickSeconds` (4 s), together with the
  marker. If they had given an errand that is still active, it fails without a reward.
- Player-killed civilians reduce the `"civilians"` faction reputation by
  `RPG_civilianReputationPenalty` (default `-5`). The implementation uses one
  mission-wide `EntityKilled` handler, which also marks dead enemies for the Scavenger skill, and no
  per-civilian triggers or polling.

Markers are generic. `RPG_fnc_addInteractionOption` automatically attaches the
sphere to every interactable object (NPC, document, prop or vehicle). Removing
the final interaction option removes it. Quest and dialogue code never calls the
marker primitives directly.

### Ambient traffic (L_ambiDrive)

`L_ambiDrive` is a self-contained third-party script folder by
[LAxemann](https://github.com/LAxemann/L_ambiDrive) that spawns
ambient civilian road traffic around players. It is started by the
`#include "L_ambiDrive\init.sqf"` line in `initServer.sqf` and is independent
of the RPG and quest systems (the builder does not touch it).

Configure it in `L_ambiDrive\config.sqf`:

| Variable | Default | Meaning |
| --- | --- | --- |
| `L_ambiDrive_maxCivs` | 25 | Maximum civilian vehicles at any time |
| `L_ambiDrive_minSpawnDistance` | 500 | Minimum distance to players when spawning |
| `L_ambiDrive_maxDistanceToPlayers` | 1500 | Maximum distance to players for spawning and deleting |
| `L_ambiDrive_speedLimitCity` | 30 | Speed limit (km/h) in cities |
| `L_ambiDrive_speedLimit` | 70 | Speed limit (km/h) outside cities |
| `L_ambiDrive_cityLookAheadSeconds` | 6 | How many seconds before a city cars slow down |
| `L_ambiDrive_increaseWithElevation` | true | Increase spawn/delete range for elevated players |
| `L_ambiDrive_elevationMultiplier` | 3 | Maximum range multiplier from elevation |
| `L_ambiDrive_maxElevationDifference` | 2000 | Height at which the maximum multiplier applies |
| `L_ambiDrive_enabled` | true | Whether traffic is active from the start |
| `L_ambiDrive_stuckCheckSeconds` | 20 | Interval for detecting insufficient vehicle movement |
| `L_ambiDrive_stuckDistance` | 2 | Minimum metres a traffic vehicle must move per stuck check |
| `L_ambiDrive_exitCleanupSeconds` | 60 | Grace period before an abandoned or destroyed traffic vehicle is removed |

Spawned vehicles are locked against player entry. Stuck vehicle/driver pairs
are removed every 20 seconds after moving fewer than 2 metres. If a driver
leaves, the driver is deleted immediately and the vehicle is deleted after
60 seconds. A wreck is also deleted after 60 seconds. Vehicle item, magazine, weapon and backpack cargo are cleared at
spawn so every traffic vehicle starts empty.

The script's own code is changed in this mission, so do not replace the folder with a fresh copy:

- **Crashes do no damage.** A `HandleDamage` handler in `spawnCar.sqf` ignores every hit without an
  ammo class (crashes, rollovers, fire). Bullets and explosions still work.
- **Spawning** keeps 50 m from the last 8 spawn spots and 15 m from any vehicle or wreck, and turns
  the car before placing it.
- **Drivers stay in the group they are created in**, because safe behaviour is stored in the group.
- **Destinations** are never inside a `civ_block` area.

To remove it, delete the `#include` line from `initServer.sqf` and the
`L_ambiDrive` folder.

## Quest authoring contract

See [Quest Authoring](quest-authoring.md) for the manifest, Eden layer/trigger
rules, APIs, checkpoint/resume contract, and current limitations. See
[Core Runtime API](runtime-api.md) for progression, economy, factions, UI, and
medical function signatures. In brief:

- Keep all quest units AI-only; do not use Player or Playable units.
- Use a bootstrap layer for the quest-area trigger, except for world layers. Optional independent pickup
  assets can use their own immediate or trigger-bound layer.
- Prefix trigger variables with `RPG_quest_<questId>_`.
- Keep quest state transitions and reward logic on the server.
- Keep checkpoints explicit; do not rely on arbitrary local variables surviving
  save/load.

## Decisions and next implementation steps

| Area | Current baseline | Still to decide/build |
| --- | --- | --- |
| Quest scope | Global campaign state | Optional character-specific quest type |
| Cleanup | Failure and completion clean tracked assets; completed, failed and canceled are final; objects with `RPG_keepAfterQuest` stay | In-game validation of kept objects |
| JIP | Full state snapshot, then refreshed state | Load/performance test with many records |
| Character identity | Stable authored slot ID | Policy for renamed/replaced slots |
| UI | Campaign Hub, HUD, and dialogue, merchant and home terminal windows | Usability testing |
| Factions | Persisted values; civilian goodwill changes civilian merchant prices | Choice/vote policy and other gameplay effects |
| Medical | Vanilla downed/revive/regen and solo self-revive | Arma MP validation and balance |

Minimum validation matrix: single-player, hosted co-op, two
simultaneous quest-start requests, JIP during a quest, restore during a
checkpointed quest, respawn with a stable character ID, failed-quest cleanup,
reward replay, missing quest trigger, and occupied-vehicle cleanup. The Arma
runtime is not available in the build environment, so these checks remain
outstanding.
