# Core Runtime API

The functions below are server-side primitives unless stated otherwise. Quest
code should call them on the server; do not let clients write the backing
hashmaps directly. Skill training is requested from configured teacher NPCs and
validated on the server. Players send each other money on the Money page of the
[Campaign Hub](#campaign-hub).

## Stable character records

Set a stable `RPG_characterId` on each playable unit, or give the unit a stable
Eden Variable Name. The ID is lowercased and follows the character slot across
respawns. If no stable ID exists, character progression will not persist.
The four playable slots use `stratis_operator_1` to `stratis_operator_4`; assign a
different stable ID to every additional playable slot.

Character records are named hashmaps in server/client runtime state. The named
fields are `xp`, `level`, `skillPoints`, `money`, `skills`
(`[[skillId, rank], ...]`) and `gear` (what `getUnitLoadout` returns, `[]` until it is first recorded).
The game overwrites `gear` with what the player carries, so to change it, change the inventory of the
player's unit. Persistence converts these records to named
field-pair arrays; runtime code should use `RPG_fnc_characterRecordGet`,
`RPG_fnc_characterRecordSet`, and `RPG_fnc_characterRecordNew` rather than
positional indexes.

Server functions identify a player by this ID. Get it from the player's unit, for example in a
dialogue or interaction handler; it returns `""` when the unit has no stable ID:

```sqf
private _characterId = [_player] call RPG_fnc_getCharacterId;
```

Level thresholds use
`RPG_xpPerLevel` multiplied by the current level; each level gained awards one
skill point. There is no maximum level.

## Progression and economy

```sqf
["character_id", 100]
    call RPG_fnc_awardExperience;

["character_id", 250]
    call RPG_fnc_addMoney;

["character_id", 75] call RPG_fnc_removeMoney;

["sender_id", "recipient_id", 50]
    call RPG_fnc_transferMoney;

["character_id", "medical"] call RPG_fnc_purchaseSkill;
```

XP and money amounts should be whole numbers. `RPG_fnc_addMoney` and
`RPG_fnc_removeMoney` change a character's balance, publish the updated snapshot
and queue persistence. Call them on the server with `[characterId, amount]`. A
removal larger than the balance is refused.

`RPG_fnc_transferMoney` returns `[success, message]`. Both characters must be online, at any
distance; the amount must be a whole number of at least 1 and the sender must have enough money.
It trusts the given sender, so it is not remote-callable. The Hub uses
`RPG_fnc_requestMoneyTransfer` with `[recipientId, amount]` instead: the server takes the sender
from the requesting machine, then tells both players.

Skill purchase uses the per-rank skill-point and money cost (`RPG_skillCosts` / `RPG_skillCostDefault`),
and maximum rank in
`rpg\config\teachers.sqf`. Teacher interactions resolve the character from the requesting
player's network owner rather than trusting a client-supplied character ID.

The medical skill has three ranks at one skill point per rank. It controls the
revive hold-action duration: `RPG_reviveSeconds` lists the seconds without the
skill and at ranks 1 to 3. Hold completion revives immediately; the independent
bleedout timer continues while a teammate is holding the revive action.

## Skill effects

- **Driving / Pilot:** rank 1 permits the driver/pilot seat; rank 2 permits
  turret, gunner, and commander seats. Rank 3 in either skill adds a hold action that fully
  repairs the vehicle the player looks at, land, air or sea, without a toolkit (`RPG_fnc_addRepairAction`,
  `RPG_repairDistance`, `RPG_repairSeconds`). Aircraft use Pilot; land vehicles and
  ships use Driving, but driving a ship needs no skill. Arma reports seat entry after it occurs, so an unauthorized
  player is immediately moved back out, or back to a passenger seat after
  switching seats inside the vehicle. Parachutes and passenger seats, including
  those that can fire personal weapons, need no skill. Static weapons do not use
  Driving: static machine guns and grenade machine guns need Weapons rank 2, mortars
  and static missile launchers need Explosives rank 3.
- **Drones (`drones`):** rank 1 permits small backpack drones (Darter and Pelican
  families, `RPG_smallDroneClasses`), rank 2 ground drones, and rank 3 all other
  aerial drones. A player without the rank is disconnected from the drone.
- **Endurance:** each rank adds 30% of the normal stamina
  (`RPG_staminaIncreasePerStaminaRank`), so rank 5 lasts 2.5 times as long. Arma
  caps the stamina pool, so the skill makes it drain slower instead of making it
  bigger. How fast it refills does not change.
- **Strength:** each rank reduces damage taken by 5%
  (`RPG_damageReductionPerStrengthRank`, applied after the damage multipliers and
  caps), increases the health recovered per regeneration tick by 5% of the base
  amount (`RPG_healthRegenIncreasePerStrengthRank`), and extends the downed time by
  `RPG_downedDurationIncreasePerStrengthRank` seconds. These values are tunable in
  `rpg\config\skillEffects.sqf`.
- **Weapons (`weapons`):** rank 1 permits rifles, rank 2 machine guns, and rank 3
  sniper rifles. Pistols and submachine guns need no skill.
- **Explosives (`explosives`):** rank 1 permits grenades and underbarrel grenade
  launchers, rank 2 explosive charges and mines, and rank 3 launchers. Smoke
  grenades and chemlights need no skill.
- **Both weapon skills:** the weapon in hand is checked twice a second: a restricted weapon stays in
  inventory but is switched away from. Every shot is checked too, also from
  passenger seats, and unauthorized shots are suppressed. An underbarrel grenade
  launcher shot needs only Explosives rank 1, but holding the rifle still needs Weapons rank 1.
- **Air Strike (`airStrike`):** the key `RPG_airStrikeKey` (default "Use Action 2" under
  Custom Controls in Arma's controls menu) calls a strike on the spot the player looks at,
  up to `RPG_airStrikeRange` metres away. After `RPG_airStrikeDelaySeconds` a jet crosses that spot from a random
  direction and a charge from `RPG_airStrikeCharges` explodes there. Kills count as the
  player's. The next strike is possible after `RPG_airStrikeCooldownSeconds`. All three settings are lists with
  one value per rank: rank 2 is faster and ready again sooner, rank 3 has a bigger blast. The cooldown is not saved with
  the campaign. Settings are in `rpg\config\skillEffects.sqf`. Server scripts can start a strike without
  the skill, at a position ASL: `[_positionASL, _rank, _player] spawn RPG_fnc_launchAirStrike;`
- **Supply Drop (`supplyDrop`):** the key `RPG_supplyDropKey` (default "Use Action 3") drops a crate by
  parachute where the player looks, up to `RPG_supplyDropRange` metres away. It lands on free ground within
  `RPG_supplyDropSearchRadius` metres of that spot, never on water. Rank 1 fills it with
  magazines for the caller's main weapon and pistol. Rank 2 adds rockets for their launcher, grenades and
  explosives. Rank 3 opens a menu that also offers the vehicles the player has unlocked, except planes. The player pays
  `RPG_supplyDropCratePrice` or `RPG_supplyDropVehiclePrice`, and the next drop is possible after
  `RPG_supplyDropCooldownSeconds`. A crate is removed after `RPG_supplyDropCrateSeconds` once nobody is near; a vehicle stays.
- **Scavenger (`scavenger`):** a hold action searches a dead enemy within `RPG_scavengerDistance` metres.
  Every body can be searched once. Rank 1 finds money (`RPG_scavengerMoney`), rank 2 also ammunition for the
  main weapon and the pistol: magazines that are not full are filled, otherwise the player gets
  `RPG_scavengerMagazines` new ones, up to `RPG_scavengerMagazineLimits` and only if they fit. Rank 3 has a chance (`RPG_scavengerUnlockChance`) to unlock the enemy's main weapon at the
  home terminals. Only weapons in `RPG_merchantCatalog` can be unlocked. `RPG_fnc_markSearchableBody` marks soldiers whose
  side is hostile to the resistance when they die.
- **Negotiator (`negotiator`):** rank 1 lowers the prices of all merchants by
  `RPG_negotiatorMerchantDiscount`, on top of civilian goodwill. Rank 2 raises the money from civilian errands by
  `RPG_negotiatorErrandBonus`. Rank 3 lowers home prices by `RPG_negotiatorHomeDiscount` and multiplies the
  goodwill lost for killing a civilian by `RPG_negotiatorPenaltyFactor`. Each player gets only their own bonus.
  It does not change the price of skill training or of ammunition at homes.

A new skill with its own key: add the key to `RPG_fnc_initSkillKeys` and start its function with
`["skillId", _range] call RPG_fnc_prepareSkillCall`. This checks training and cooldown and returns the spot the player
looks at as position ASL, or `[]`. After use, set `RPG_skillReadyAt set ["skillId", time + _cooldown];`.
`RPG_fnc_getSkillRank` returns the rank of the local player; server code passes a character ID as second argument.

Weapon classes are categorized from their `CfgWeapons` type and common class
name prefixes (`srifle`, `lmg`, `mmg`, `mgun`). Add nonstandard or mod weapon
classes to `RPG_weaponSkillOverrides` in `rpg\config\skillEffects.sqf` with the skill and rank they need,
for example:

```sqf
RPG_weaponSkillOverrides = createHashMapFromArray [
    ["myMod_customLMG", ["weapons", 2]]
];
```

`[_weaponClass] call RPG_fnc_getWeaponSkill` returns that `[skillId, rank]`, or `["", 0]` for a weapon
that needs no training. To check on a client whether its player may use a weapon:

```sqf
([_weaponClass] call RPG_fnc_getWeaponSkill) params ["_skillId", "_rank"];
private _canUse = ([_skillId] call RPG_fnc_getSkillRank) >= _rank;
```

### NPCs as agents

`agents.sqf` in the mission folder creates merchants, teachers and other NPCs as agents.
`RPG_fnc_createNpcs` runs it on the server at every mission start, before any quest code, so quests can
use these NPCs at once (see [Campaign NPCs](quest-authoring.md#campaign-npcs)).

1. Place the characters in a separate Stratis scenario. A character that is also placed
   in this mission would appear twice, once as a normal unit.
2. Put the registration call (`[this, ...] call RPG_fnc_registerMerchant;` and so on) in
   each character's init field.
3. Choose **Tools > 3DEN Agency > Export Agents to SQF (Agents Only)**.
4. Replace the whole content of `agents.sqf` with the export. Repeat this after each change.

The export runs the init field calls after it has created all agents. It uses only game
commands, so players do not need the Eden Agency mod. Its `remoteExec` calls only target
commands, and `CfgRemoteExec` restricts only functions.

`setName` does not work on units in multiplayer. When `RPG_fnc_createNpcs` loads the file, it
therefore also stores each exported name in `RPG_dialogueName`, which dialogue shows to
every player. A `RPG_dialogueName` set in the init field wins over the exported name.

### Skill teacher NPCs

Register a placed or server-spawned NPC with the skills it teaches:

```sqf
[this, ["driving", "stamina"]] call RPG_fnc_registerSkillTeacher;
```

Registration is explicit; ordinary NPCs do not become teachers automatically.
Put the call in the teacher's Eden init field (it waits for the config to load), or call it from server code
after spawning the unit. It adds a "I want to learn a skill" dialogue topic that
runs the standard skill-learning path (see Dialogue system > Skill training).
Pass an empty list to remove the topic:

```sqf
[_teacher, []] call RPG_fnc_registerSkillTeacher;
```

Prices are set in `rpg\config\teachers.sqf`: `RPG_skillCosts` holds a `[skillPoints, money]` pair per rank,
e.g. `["weapons", [[1, 1000], [1, 1500], [1, 2000]]]`. Ranks that are not listed cost
`RPG_skillCostDefault` (`[1, 1000]`). Only Strength uses the default,
the others have their own prices. Civilian reputation changes the money part at every teacher
by the same share as at [civilian merchants](#merchant-npcs-and-equipment-unlocks).
`[_skillId, _rank] call RPG_fnc_getSkillCost` returns the final `[skillPoints, money]`.
Skill display names are in `RPG_skillNames`. Skill definitions are
`[skillId, maxRank]`. `RPG_skillRankNames` optionally says what each rank teaches; the teacher's list
shows it, e.g. "Weapons, rank 2 (machine guns)".

### Map markers of merchants and teachers

The first conversation of any player with a merchant or teacher puts a marker at the NPC's position on
the map of all players. `RPG_fnc_updateNpcMarker` does this for every NPC registered with the two functions
above and below, so do not place Eden markers for them. The campaign save keeps the dialogue names of these
NPCs (`RPG_metNpcs`), so each one needs a name of its own that stays the same.

The marker shows the shop name, or "Teacher". For another text, add this to the NPC's init field:

```sqf
[this, "Driving School"] call RPG_fnc_npcMarkerTitle;
```

### Introductions of NPCs

An NPC can say something about themselves the first time a player talks to them. Add this to the init field of a merchant,
teacher or any other NPC with dialogue topics:

```sqf
[this, [
    "Hey, you look like you could use some exercise.",
    "I spend all my time on the basketball court. I could show you some stuff."
]] call RPG_fnc_npcIntroduction;
```

The lines come one after the other and can be skipped, then the NPC's usual options follow in the same conversation.
The introduction replaces the random greeting. A single line can be given as plain text instead of a list.

It is said once in a campaign, to whoever talks to the NPC first; everyone else reads the lines as subtitles. The saved list
`RPG_metNpcs` records it, as for the map markers, so each of these NPCs needs a name of its own. To hear
it again while testing, run `RPG_metNpcs = RPG_metNpcs - ["Thanos Tavoularis"]` on the server in the debug console.

For a voice file, write `[text, sound, seconds]` instead of a text, as in quest dialogue. The sound is a path in the mission
folder and is skipped while the file is missing; without the seconds, the time follows from the text length:

```sqf
[this, [["I spend all my time on the court.", "audio\introductions\thanos1.ogg", 3.5]]] call RPG_fnc_npcIntroduction;
```

## Merchant NPCs and equipment unlocks

Register a placed unit or agent in its Eden init field:

```sqf
[this, [
    "vehicle_civilian",
    "vehicle_light",
    "gear_handgun",
    "gear_rifle",
    "gear_backpack"
], "Independent Quartermaster"] call RPG_fnc_registerMerchant;
```

The optional fourth argument marks a merchant as civilian for goodwill
pricing. If omitted, it is inferred from the unit's side, or from the class for agents:

```sqf
[this, ["gear_optics", "gear_utility"], "Civilian Trader", true]
    call RPG_fnc_registerMerchant;
```

The first argument is the merchant unit or agent. The category array determines
which stock topics are registered. An offered vehicle category adds a
"Buy vehicles" topic; offered gear categories add "Buy gear". Passing an empty
category array removes both topics.

Catalog categories and their icons live in `RPG_merchantCategoryDefinitions`. Catalog records live
in `RPG_merchantCatalog` as `[className, categoryId, price, configKind]`. Items with price 0 (map, compass, watch, radio) are
unlocked for every player from the start; they are not stored in `RPG_merchantUnlocks`.
Names and pictures are resolved from `CfgVehicles`, `CfgWeapons`, or
`CfgGlasses`. Unknown or unavailable classes are ignored in the menu.

Every player has their own unlocks: purchasing an item adds its class name to the
buyer's list in `RPG_merchantUnlocks` (`characterId -> [className, ...]`). A client receives
only its own list and the items with price 0, as the hashmap `RPG_clientMerchantUnlocks`. The purchase RPC rechecks merchant
distance, offered category, the player's unlocks and the player's character
balance on the server. Purchasing subtracts credits and publishes/persists the
new unlock and balance. `RPG_fnc_receiveStateSnapshot` rebuilds an open merchant window or home terminal when
the player's balance has changed. The merchant window sorts categories in catalog
order and the items in each category by price, cheapest first. Items with the same
price are sorted by name. Attachments that fit an equipped weapon (`RPG_fnc_getWeaponFits`, based on
`compatibleItems`) come first and the others are grey, but can still be bought. Below "Weapon Attachments" the
window adds a "For your <weapon>" filter for each equipped weapon. Category filters remain available in "ALL OFFERED" or
one category at a time.

Civilian merchants apply civilian faction reputation to base catalog prices:
`basePrice * (1 - (civilianReputation / 100 * 0.25))`, rounded to whole credits. Reputation
is clamped to `-100..100`, so civilian prices range from 25% below to 25% above base. The 0.25
is `RPG_civilianDiscountMax` in `rpg\config\merchants.sqf`. The Negotiator skill lowers the price of every
merchant, see [Skill effects](#skill-effects). Prices the player sees and pays come from
`[_merchant, _basePrice, _characterId] call RPG_fnc_getMerchantPrice`.

Available vehicle category families:

- `vehicle_civilian`
- `vehicle_light`
- `vehicle_armor`
- `vehicle_air`
- `vehicle_drone`: aerial and ground drones. Controlling one also takes the UAV Terminal from
  `gear_utility`, equipped at a gear terminal, and the Drones skill

Available gear category families:

- `gear_handgun`
- `gear_smg`
- `gear_rifle`
- `gear_marksman`
- `gear_sniper`
- `gear_machinegun`
- `gear_launcherdumb`
- `gear_launcherlock`
- `gear_attachments`: scopes, suppressors, lights, lasers and bipods
- `gear_optics`
- `gear_uniform`
- `gear_vest`
- `gear_headgear`
- `gear_backpack`
- `gear_utility`

## Homes

Place one Eden Game Logic for each purchasable home and set its variable
name. Put this in the Game Logic init field:

```sqf
[this, "home_alpha", "Alpha Home", 5000] call RPG_fnc_registerHome;
```

The first argument is the Eden logic; the second is the home ID. The logic
position is the home position. Terminal names default to
`home_alpha_vehicles`, `home_alpha_gear` and `home_alpha_ammo`.
The optional fourth through sixth arguments override them:

```sqf
[
    this,
    "home_alpha",
    "Alpha Home",
    5000,
    "alpha_vehicle_terminal",
    "alpha_gear_terminal",
    "alpha_ammo_terminal"
] call RPG_fnc_registerHome;
```

Place the three terminal objects in Eden and register them by explicit IDs:

```sqf
[this, "home_alpha", "vehicles"] call RPG_fnc_registerHomeTerminal;
[this, "home_alpha", "gear"] call RPG_fnc_registerHomeTerminal;
[this, "home_alpha", "ammo"] call RPG_fnc_registerHomeTerminal;
```

Without explicit parameters, terminal objects can use variable names ending in
`_vehicles`, `_gear`, `_ammo` or `_bed`; the prefix becomes the home ID.

### Beds

Any object can be a bed. Place it in Eden, keep it a normal object (not a simple object),
and put this in its init field:

```sqf
[this, "home_alpha", "bed"] call RPG_fnc_registerHomeTerminal;
```

Once the home is owned, any player can hold the "Sleep" action and pick a time from
`RPG_sleepOptions`: 8 AM, 4 PM or midnight. It always skips to the next time the clock
shows that hour. All players see a black sleep screen while the server sets the time on every machine and
picks random clouds, rain and wind. Each option has its own chance of low valley fog, which
lifts within an hour, and of moody clouds: 60% and 70% at 8 AM, 10% and 50% at 4 PM, 25% and
50% at midnight. Rain only comes with heavy clouds. Players cannot be hurt or move meanwhile.

Sleeping is refused while any player is downed, in a conversation, or in a moving or flying
vehicle. Tuning is in the `RPG_sleep*` values in `rpg\config\homes.sqf`. Server handler:
`RPG_fnc_sleepAtHome` (`[bed, player, optionRecord]`); client screen:
`RPG_fnc_showSleepScreen` (`[timeText]`).

An object with several interaction options can set the public variable
`RPG_interactionTitle` to replace the default "Interact" title, as beds do.

Purchasable homes show a `Sign_Sphere200cm_F` blue sphere and 3D name/price label. The
scroll-wheel action, available within `RPG_homePurchaseRadius` (12 m, height ignored), opens a window
with the price before buying the shared home. The server does not check the distance again. The buyer pays, and all players can use the home.
To give a home to the players without payment, for example as a quest reward, call this on the server:

```sqf
["home_alpha"] call RPG_fnc_giveHome;
```

Purchased homes get a green sphere and a map marker. Clicking near that marker on the open map
fast travels there at once and for free. Fast travel is refused while the player is downed or in
any vehicle.
The purchase window shows the picture `rpg\ui\images\homes\<homeId>_co.paa` (1024x512, shown at
8:3). A home without that file gets the default picture `home_art_co.paa`.
Owned terminals expose a hold action that opens the terminal
dialog.

Each home with a vehicle terminal needs an Eden marker of type "Empty" named
`<homeId>_vehiclespawn`, for example `home_alpha_vehiclespawn`. Vehicles appear there
and face the marker's direction. Keep `RPG_homeVehicleClearRadius` (7 m) around it clear.

The ammunition terminal offers `RPG_ammoStock` (grenades and explosives) plus all
magazines that fit the equipped weapons. Goods the player lacks the skill rank to use get a red lock and the needed
rank in the details, by the same rules as firing them; they can still be bought. Prices per piece, from
`rpg\config\homes.sqf`:

- `RPG_ammoPrices` holds fixed prices by magazine class and wins over everything else.
- Bullet magazines cost `rounds * hit * hit * RPG_ammoPriceBulletFactor`, in steps of 5.
- Other rockets and missiles cost `RPG_ammoPriceRocket`; anything else `RPG_ammoPriceOther`.

Client helpers: `RPG_fnc_equipHomeGear` (`[className]`, returns a message),
`RPG_fnc_removeUnfitAmmo`, and `RPG_fnc_stowInventory` (`[loadoutEntries, preferredContainer]`,
returns false if something had to go on the ground). Server requests:
`RPG_fnc_requestHomeAmmo` and `RPG_fnc_requestHomeVehicle`, both `[terminal, className, player]`.

## Vehicle spawn points

Place an Eden Game Logic, turn it to the direction the vehicle should face, and put this in
its init field:

```sqf
[this, ["C_Offroad_01_F", "C_Quadbike_01_F"]] call RPG_fnc_registerVehicleSpawn;
```

The array is required and can hold any vehicle classes: land vehicles, aircraft, boats or
drones. One is picked at random for every new vehicle, so repeat a class to make it more
likely. Unknown classes are skipped and written to the RPT log.

Boats on water always start at the surface. Everything else spawns at the height of the logic,
so roofs and piers work. Keep spawn points at least 10 m apart, and farther for large aircraft,
because any vehicle within `RPG_vehicleSpawnRadius` (7 m) blocks a new one. See
`systems-overview.md` for when vehicles are removed.

## Interaction system

Players interact with NPCs and objects through Arma hold actions attached to
the target. Holding for `RPG_interactHoldSeconds` (0.25 s, set in `rpg\config\general.sqf`) executes the option.
At most `RPG_interactDistance` (3 m) from an object, the action is visible and no custom hotkey binding
is required. One option uses its label as the hold-action title; several options
use "Interact" and open a local list menu.

Server API (options live in the public object variable `RPG_interactions`, so
they reach joining players and late-streamed objects automatically):

```sqf
// The handler runs on the server, scheduled, as [_object, _playerUnit, _args].
// _args is whatever you pass as the fifth parameter, e.g. the quest ID.
[_note, "read", "Read note", {
    params ["_object", "_player", "_args"];
    _args params ["_questId"];
    [_questId, "found_note"] call RPG_fnc_setQuestCheckpoint;
    [_object, "read"] call RPG_fnc_removeInteractionOption;
}, [_questId]] call RPG_fnc_addInteractionOption;
```

Two optional values after the arguments set the distance in metres and the hold time in seconds;
0 keeps the default:

```sqf
[_note, "read", "Read note", _handler, [_questId], 2, 1.5] call RPG_fnc_addInteractionOption;
```

They apply to the whole object, so the option added last decides. The distance can only be
shorter than `RPG_interactDistance`, because the server refuses anything farther away.

Options are not saved; add them again from the quest's `init.sqf` at every
mission start. The server revalidates the caller, distance, and that the option
exists before running the handler. Any object can be interactable; pair it with
Markers are automatic. Whenever an object receives at least one interaction
option, it gets an interaction sphere; removing the final option removes it.
The sphere is yellow (`RPG_interactionMarkerColor`). Above merchants and teachers with nothing new to say it is purple
(`RPG_serviceMarkerColor`): they have only goods and training, and players have heard their
[introduction](#introductions-of-npcs). It turns yellow again by itself as soon as they get another topic, such as a quest.
Quest and dialogue code must not create or remove markers directly.

## Runtime civilian quests

Spoken lines are in `RPG_civilianVoiceLines` (`rpg\config\civilians.sqf`) and are said with
`RPG_fnc_civilianSay [_civilian, _lineId]`. The voice file is `audio\civilian\<lineId>.ogg`; it is
played straight from the mission folder (no build) and skipped while missing. Lines listed in
`RPG_civilianUnvoicedLines` are text only.

Standing ambient civilians with `RPG_civilianOffersQuest` have a
topic without a label, so the civilian starts to talk about it as soon as a player interacts, without a
menu. `RPG_fnc_registerCivilianQuestGiver` attaches the topic;
`RPG_fnc_offerCivilianQuest` chooses one local family and creates a normal
runtime quest definition, state, task and reward. The quest is active as soon as the civilian has asked for help. Each
civilian gives only one quest and then has nothing more to say, also after it is completed or canceled.

With the chance `RPG_civilianTipChance`, the civilian tells the player about an enemy place instead
(`RPG_fnc_giveCivilianTip`): a random authored quest with [`simpleKillQuest`](quest-authoring.md#world-layers) that has not
started and whose prerequisites are met. That starts the quest, so its task shows everyone the place. The civilian says one of the
voice lines whose ID starts with `tip_`; add lines to get more variety. The tip counts as the civilian's one quest. If no
such quest is open, the civilian has a normal job.

The implemented families are:

- **Donate:** the giver gets a topic to give them `RPG_civilianQuestDonateAmount`, which completes the quest. The
  menu opens right after the request, so the player can pay at once, or come back later. Nothing is taken
  before that.
- **Deliver message:** create one standing target civilian within about 250 m, who cannot be
  hurt. Delivering the message through its dialogue topic completes the quest. The target then
  walks off in a random direction and is removed after `RPG_civilianLeaveSeconds`.
- **Return dropped bag:** create one suitcase interaction within about 180 m and add a
  "Return the dropped bag" topic to the giver after it is picked up. Returning it
  completes the quest.
- **Scout location:** create a visible yellow sphere and a 12 m server trigger within about
  200 m. The first player to enter completes the quest for the whole campaign, without going back
  to the giver.
- **Find a lost relative:** a man with a name and described clothes stands in another town or smaller named place, at least
  `RPG_civilianRelativeMinDistance` away. The map shows only a search area (`RPG_civilianSearchRadius`). Talking to him completes the quest. Some
  relatives hide and pay `RPG_civilianHushMoney` if the player keeps quiet.
- **Ask the neighbours:** three marked neighbours each say what they know about a small crime. One of them did it,
  and the statements, which are collected in the objective, give him away. Back at the giver the player
  names one. The wrong name fails the quest.
- **Settle a dispute:** two neighbours shout at each other. After hearing both, the player picks the fair solution (double
  goodwill), a bad one (the quest fails), takes a side (`RPG_civilianDisputeBribe`), or pays
  `RPG_civilianDisputePayment` (normal goodwill, no money).
- **Escort to safety:** a man follows the player who talks to him to a house 500 to 1200 m away, on foot or as a passenger.
  He waits when his leader is too far away. With `RPG_civilianEscortAttackChance`, armed men attack on the way. The
  quest fails if he dies.
- **Urgent medicine:** bring medicine to a marked person in time. The objective shows the minutes left. Too late
  still completes the quest, for half the money and no goodwill.
- **The buried suitcase:** in a marked area, a metal detector beeps faster the closer the nearest player on foot
  is. Returning the suitcase completes the quest. Claiming to have found nothing pays `RPG_civilianSuitcaseMoney`.
- **Bring my car home:** drive a car from a road 500 to 1300 m away to its owner, park it and get out. A part damaged by half
  or more halves the money, and a wreck fails the quest. Only offered if the player who asks has Driving rank 1. The car stays until
  all players have left it behind.

Endings that help only the player (keeping quiet, taking a side, keeping the suitcase money) pay more and give no goodwill.

| Family | `RPG_civilianQuestTypes` | XP | Money |
| --- | --- | --- | --- |
| Donate | `donate` | 20 | 0, and the player who gives the money pays 50 |
| Deliver message | `message` | 20 | 50 |
| Return dropped bag | `bag` | 30 | 75 |
| Scout location | `scout` | 30 | 60 |
| Find a lost relative | `relative` | 60 | 200, or 300 for keeping quiet |
| Ask the neighbours | `witness` | 40 | 100 |
| Settle a dispute | `dispute` | 40 | 75, 150 for taking a side, 0 when the player pays |
| Escort to safety | `escort` | 70 | 200 |
| Urgent medicine | `medicine` | 50 | 150, or 75 when late |
| The buried suitcase | `suitcase` | 50 | 100, or 250 for keeping the money |
| Bring my car home | `car` | 40 | 125, or 62 when damaged |

Every online player with a character ID gets the XP and money, and more money with rank 2 of the Negotiator skill. Completion also raises civilian
goodwill.

Targets are on land, outside `civ_block` markers and outside world layers whose enemies are not cleared yet. If no
place is found, the giver says so and the quest does not start. Players can talk to them again and may get another kind. Several givers can each have an active quest. If the giver dies, the quest fails without a reward.

Runtime quest tuning is in `rpg\config\civilians.sqf`:

- `RPG_civilianQuestChance`: chance that a standing civilian has a job or a tip.
- `RPG_civilianTipChance`: chance that they tell about a `simpleKillQuest` instead.
- `RPG_civilianQuestTypes`: families to pick from; remove one to stop offering it.
- `RPG_civilianQuestDonateAmount`: fixed donation request.
- `RPG_civilianLeaveSeconds`: how long the recipient of a message walks away before they are
  removed; the default is `20`.
- `RPG_civilianQuestReputation`: civilian faction goodwill granted on completion.
- `RPG_civilianQuestRewards`: `[xp, money]` rewards keyed by family.
- `RPG_civilianNames`, `RPG_civilianUniforms`, `RPG_civilianHeadgear`: names and described clothes of the people in quests.
- `RPG_civilianRelativeStories`, `RPG_civilianCases`, `RPG_civilianDisputes`: the texts of the relative, witness and
  dispute quests. Add records to get more variants.
- The settings of each newer family stand under its own heading in that file.
- `RPG_civilianReputationPenalty`: civilian faction reputation lost when a player
  kills a civilian; the default is `-5`.

The server helpers `RPG_fnc_startCivilianQuest`,
`RPG_fnc_finishCivilianQuest`, `RPG_fnc_cancelCivilianQuest`, and
`RPG_fnc_failCivilianQuest` manage the lifecycle. All three endings call `RPG_fnc_releaseCivilianQuest`, which removes
topics, markers and the task and turns the people of the quest into ambient civilians. `finishCivilianQuest` takes
other money and goodwill as its fourth and fifth argument.

To add a family, write `RPG_fnc_start<Name>Quest`, which gets `[_giver, _questId]` and returns `""` or the voice line ID of a
failure, and add it to `RPG_fnc_startCivilianQuest`, `RPG_fnc_offerCivilianQuest` (name) and the config (type, reward, lines
`offer_<type>` and `status_<type>`). Helpers: `RPG_fnc_findCivilianQuestPosition`, `RPG_fnc_findCivilianTown`,
`RPG_fnc_isCivilianQuestSpot`, `RPG_fnc_spawnQuestCivilian`, `RPG_fnc_addCivilianQuestMarker` and
`RPG_fnc_setCivilianQuestTask`. `RPG_fnc_showNoticeToAll` shows a notice to every player.

Runtime assets are tracked
under `RPG_runtimeQuestAssets` and deleted by the shared quest cleanup path.
Active quests with `allowCancel: true` can be canceled from the Campaign Hub.
Terminal civilian quest IDs, definitions and task records are deleted; only
completed quest IDs needed as prerequisites remain in campaign completion data.

## Dialogue system

Conversations are built from **topics**. An NPC with at least one topic gets a
"Interact" interaction; interacting opens a menu of the object's currently
available topics (plus "Goodbye"), so several quests, a skill teacher and an
explicit quest offer can share one NPC. Topics appear in the order they were added, except that
merchant and skill teacher topics always come last, just before "Goodbye". Picking a topic runs its handler, a scheduled
server script that drives the conversation line by line. When the handler
returns, the player is back at the topic menu. A topic with the label `""` is not in the menu: the NPC starts with it at once.
Its handler must be code that ends the conversation or removes the topic.

In the first conversation with any player, an NPC says their [introduction](#introductions-of-npcs), if they have one.
Otherwise, if an NPC has only merchant and teacher topics to offer at the start of a conversation, they first say a
random line of `RPG_greetingLines` (`rpg\config\general.sqf`). The voice file is
`audio\greetings\voice<number>\<lineId>.ogg`; it is played straight from the mission folder (no build)
and skipped while missing. `RPG_greetingVoices` sets the voice of an NPC by dialogue name; everyone else
gets one of the `RPG_greetingVoiceCount` voices derived from their name, so each NPC always keeps the same voice.

```sqf
// Register on the server (e.g. in the quest's init.sqf). Not saved: re-register at every start.
[_npc, "greet", "Who are you?", {
    params ["_npc", "_player", "_args"];
    [_npc, "Just a local. Keep your voice down.",
        [_args select 0, "greet.ogg"] call RPG_fnc_questAudio, 3.5] call RPG_fnc_dialogueSay;
    private _answer = [_player, [
        ["help", "Can you help us?"],
        ["threat", "Talk, or else."]
    ], "What do you say?"] call RPG_fnc_dialogueAsk;
    switch (_answer) do {
        case "help": { [_npc, "Maybe. Come back when it's quiet."] call RPG_fnc_dialogueSay; };
        case "threat": {
            [_npc, "Please, no!"] call RPG_fnc_dialogueSay;
            [_player] call RPG_fnc_endDialogue;      // closes the window and unfreezes everyone
            _npc doMove (_npc getPos [200, random 360]);   // code after endDialogue still runs
        };
    };
}, [_questId], {
    // optional condition [_npc, _player, _args] -> bool; false hides the topic
    (RPG_questStates getOrDefault [(_this select 2) select 0, ""]) isEqualTo "active"
}] call RPG_fnc_addDialogueTopic;

[_npc, "greet"] call RPG_fnc_removeDialogueTopic;
```

For dialogue that belongs to a quest, use `addQuestDialogueTopic` or pass the
quest ID as an optional seventh parameter to `addDialogueTopic` instead of
without managing a marker yourself. It makes the same topic available through
the normal dialogue menu and automatically shows the quest sphere while the
topic is registered:

```sqf
[
    _npc,               // NPC or other object
    _questId,
    "report_contact",   // topic ID
    "Report the contact",
    {
        params ["_npc", "_player", "_args"];
        [_npc, "The contact is safe."] call RPG_fnc_dialogueSay;
    },
    [_stageData]
] call RPG_fnc_addQuestDialogueTopic;

// Removes it and refreshes the sphere.
[_npc, _questId, "report_contact"] call RPG_fnc_removeQuestDialogueTopic;
```

Instead of the handler code, both functions also accept a list of nodes for a branching
conversation, run by `RPG_fnc_dialogueTree`. That is the simplest way to write quest dialogue; see
"Quest dialogue" in `quest-authoring.md`. `addQuestDialogueTopic` takes an optional condition as
its seventh argument.

Use this for quest offers, in-progress updates and final report/completion
dialogue. Quest code adds the topic only at the appropriate stage and removes it
afterward. When any attached offer or quest-dialogue topic is registered, the object gets a
single sphere. The offer helper uses `addQuestOfferTopic` because it additionally
starts the quest.

- **`RPG_fnc_dialogueSay [_speaker, _text, _sound, _duration]`**: one line, shown to
  every player (the speaker's line also appears in the conversation window). A
  voice file, if given, plays for everyone nearby. The script waits `_duration`
  seconds (`-1` derives it from the text length via `RPG_dialogueMinSeconds` and
  `RPG_dialogueSecondsPerCharacter`; set it to the voice file's length when
  using audio) so lines auto-advance. Called **outside** a conversation (any
  server code, even unscheduled, e.g. from an interaction handler or trigger) it
  is a plain subtitle with no window, no lock: the "not yet, finish the task
  first" case. The speaker can also be a player.
  In a conversation, the player can skip a line with the window's Skip button, which stops its
  voice and lets the script continue at once.
- **`RPG_fnc_dialogueAsk [_player, _options, _prompt]`**: shows answer options to the
  player in the conversation and waits. `_options` is
  `[[id, label, enabled, tooltip], ...]` (`enabled` and `tooltip` optional;
  disabled entries are greyed out and cannot be chosen). Returns the chosen
  ID, or `""` if the conversation ended or was cancelled (just exit your handler).
  Everyone else sees the chosen answer as a subtitle. Click, or press 1-9 /
  Enter.
- **`RPG_fnc_endDialogue [_player]`**: ends the conversation now. Use it for
  "close the dialogue and do something" (NPC flees, quest starts, skill bought).
  Without it the player returns to the topic menu.
- **`RPG_fnc_questAudio [questId, "file.ogg"]`**: mission path of a voice file.
  Put audio (`.ogg`, `.wav`, `.wss`) in `quests\<id>\audio\`; it is played from there.

Who sees what: the player who used "Interact" gets the dialogue window and makes
the choices. Every other player sees speaker lines and the chosen answers as
subtitles above the HUD and hears the voice lines. Only one conversation per
NPC and per player at a time ("They are busy talking right now").

Protection: while a conversation runs, the player and the NPC are invincible
and captive (AI ignores them) and the NPC cannot move;
the previous damage/captive state is restored on every way out (end, Esc,
goodbye). The open window blocks the player's movement keys, so the conversation
cannot be walked away from; no script resets the player's position. The only watchdog ends
a conversation if the NPC is deleted/dies or the player disconnects/dies.

Facing: the NPC turns smoothly to the player (`RPG_fnc_faceDialoguePlayer`) and turns back to
the old direction when that player is more than `RPG_dialogueTurnBackDistance` (5 m) away, so a
merchant still faces the player in the shop window. An NPC who walks on keeps the new direction.
NPCs in a vehicle, attached to something or in an animation with "sit" in its name are not turned.
For any other fixed pose that must not turn, put this in the init field:
`this setVariable ["RPG_noDialogueTurn", true, true];`

Talking: while an NPC says a line, their lips move and they gesture (`RPG_fnc_animateTalking`). Unarmed
NPCs who stand still play talking animations (`RPG_talkAnimations`) and stay in place until the line is
over. Those who are armed, kneel or walk nod or point (`RPG_talkGestures`). This is automatic for
`dialogueSay`, `ambientSay`, ambient dialogue and speeches, lasts as long as the line and needs no lip files.
Anyone sitting, in a vehicle or in a special
animation moves only their lips. NPCs with "Enable Simulation" off in Eden cannot be animated; to let
one gesture, turn it on and disable their AI instead.

Ending: there is no force-cancel key (Esc is ignored). Add
`[] call RPG_fnc_dialogueEndOption` (label `RPG_dialogueEndLabel`, default
"Goodbye.") to any option list where the player should be able to leave. The
topic menu and the skill list include it automatically. Picking it ends the
dialogue and `dialogueAsk` returns `""`, so treat `""` as "exit your handler".
If the window is closed unexpectedly the client asks the server to rebuild it. Ambient civilians in a conversation are not despawned.

Persistence and JIP: topics, like interaction options, are runtime state and
are not saved. Quest `init.sqf` runs at every start (also after loading a
save), so register topics there and use conditions based on persistent data
(`RPG_questStates`, quest checkpoints, character records) to decide what an NPC
says. A player who joins mid-conversation sees later lines and answers only.

### Ambient dialogue

People who just talk while everyone keeps playing: a beggar, a market trader, two guards. Each line
appears in the normal chat log as `Name: text`, and an optional voice file plays in 3D from where the
speaker stands. Only players within range get it, and all of them get the same line. Whoever comes
into range while a line is running gets its text and the rest of the voice. It works for units,
agents and other objects such as a radio.

To choose the name, set it in the same init field:
`this setVariable ["RPG_dialogueName", "Beggar", true];`

For lines that repeat while players are near, put this in the init field of the person, in the
mission, in the `agents.sqf` scenario or in a quest layer:

```sqf
[this, [
    "Spare a coin?",
    ["I had a boat once.", "audio\boat.ogg", 2.5]
]] call RPG_fnc_registerAmbientDialogue;
```

- **`RPG_fnc_registerAmbientDialogue [_speaker, _lines, _distance, _pause]`**: `_lines` holds texts
  and `[text, sound, duration]`. One is picked at random, never the same twice in a row. The first
  comes as soon as a player is within `_distance` (`-1`, the default, uses
  `RPG_ambientDialogueDistance`, 20 m). `_pause` is `[shortest, longest]` silence in seconds between
  two lines (default `RPG_ambientDialoguePause`, 15 to 40). Register again to replace the lines, or
  with `[]` to stop. The person is silent while in a conversation and stops for good when dead.
- **`RPG_fnc_ambientSay [_speaker, _text, _sound, _duration, _distance]`**: one line, now. In
  scheduled code such as `steps.sqf` it waits until the line is over, so calls in a row make a
  conversation between several people:

```sqf
[_guardA, "Did you hear that?"] call RPG_fnc_ambientSay;
[_guardB, "Just a goat. Relax."] call RPG_fnc_ambientSay;
```

Both run on the server, and neither is saved: like topics, register again at every start (init
fields do that by themselves). Set `duration` to the length of the voice file.

Voice files of a quest go into its `audio\` folder and are named with `RPG_fnc_questAudio`. In an init
field of a quest layer, write the quest ID out: `["my_quest", "boat.ogg"] call RPG_fnc_questAudio`.
Files for the main mission can be anywhere in the mission folder. Create a folder such as `audio` and give the path from the mission folder, as above.

The voice stays where the line began, even if the speaker walks on.

### Speeches

A speech is played once, with all its lines in order, when the first player gets close. For example
a pastor at a funeral, heard across the graveyard:

```sqf
[_pastor, [
    ["We are gathered here today.", [_questId, "pastor1.ogg"] call RPG_fnc_questAudio, 4],
    ["He was a good man.", [_questId, "pastor2.ogg"] call RPG_fnc_questAudio, 3.5]
], 60, 25] call RPG_fnc_registerAmbientSpeech;
```

- **`RPG_fnc_registerAmbientSpeech [_speaker, _lines, _distance, _startDistance]`**: `_lines` is a
  list as for ambient dialogue; one line is enough. Players within `_distance` read and hear a line
  (`-1`, the default, uses `RPG_ambientDialogueDistance`, 20 m). The speech starts when a player is
  within `_startDistance` (default: the same as `_distance`). Register again to play it once more, or
  with `[]` to cancel it.
- **`RPG_fnc_waitForAmbientSpeech [_speaker]`**: waits in scheduled code until the speech is over.
  Returns false if the speaker died instead.

Make `duration` longer than the voice file for a pause after a line. Once started, the speech goes on
even if everybody leaves. It is interrupted while a player talks to the speaker and ends when the
speaker dies. Someone with a speech and random lines says the random lines only after the speech.

Someone who arrives late joins in at once: they read the current line and hear its voice from the point
it has reached. A single long voice file therefore works too, as the sound of a single line that lasts
as long as the file.

Whether a speech was already given is not saved. From an init field it plays again after a new mission
start and when its quest layer was removed and spawns again. An Arma savegame does continue where it
was. To play it only once in the campaign, tie it to a task in `steps.sqf`, see
[Quest dialogue](quest-authoring.md#quest-dialogue).

### Skill training

`[_npc, _player, _skillIds] call RPG_fnc_dialogueSkillTraining` is the standard
learn-a-skill path (what `registerSkillTeacher` uses). It lists only the next
rank of each skill the player can learn now, with skill-point
and money prices; entries the player cannot afford are greyed with a tooltip.
Choosing one trains it, closes the dialogue and shows a "Skill learned" notice.
Call it from your own topic handler to build a custom teacher.

### Quest offers

`addQuestOfferTopic [_source, _questId, _label]` explicitly attaches one
quest to an NPC, document, vehicle or other object. Quest code adds and removes the topic to control exactly when
the offer is present. `registerQuestGiver`
can be called from an Eden init field (it waits for the saved quest states). Quests that
are active, completed, failed or canceled are not offered. It is only a convenience wrapper for several explicit IDs:
`[_source, ["quest_a", "quest_b"]] call RPG_fnc_registerQuestGiver`. It does not
discover available quests or offer every quest to every source.

An offer disappears by itself when the quest starts. To take it back earlier,
remove its topic, whose ID is `quest:<questId>`. The quest stays `available`:

```sqf
[_source, "quest:rescue_contact"] call RPG_fnc_removeDialogueTopic;
```

The topic handler `RPG_fnc_dialogueQuestOffer [_source, _player, _questId]` says the
manifest `briefing`, starts the quest and closes the dialogue. There is no accept or decline: a quest that was offered
is active, and players cancel it in the Campaign Hub if its `allowCancel` is `true`. If the quest cannot start yet, for example
because of a missing prerequisite, a banner says why. The floating quest sphere is automatic: it appears whenever at least
one explicit quest-offer or quest-dialogue topic registered on that object and
is removed when no quest-specific dialogue remains registered.

`[_questId] call RPG_fnc_getQuestStartProblem` returns why a quest cannot start now, or `""` when it can.

## Factions

```sqf
["stratis_resistance", 25] call RPG_fnc_setFactionReputation;
```

Reputation is campaign-wide and clamped to `-100..100`. The function sets the value; it does not
add to it. This currently records and synchronizes a value; the `"civilians"` value changes
civilian merchant and skill training prices. Civilian quests and civilian kills change that value by themselves, see
[Civilian goodwill](systems-overview.md#civilian-goodwill).
Reputation does not yet alter hostility, patrols, or dialogue.

## Quest and task functions

See [Quest Authoring](quest-authoring.md) for quest lifecycle, checkpoints,
spawn sets, failure/completion cleanup, resume scripts, and task signatures.

## Campaign Hub

Players can open the first-pass UI from the local action menu, or mission code
can open it with:

```sqf
[] call RPG_fnc_openRpgMenu;
```

The Overview page sums up everything: level, XP, credits, skill points, campaign progress, all
skills with their ranks, quests, objectives, homes and faction standings. A click on a row
opens the page with the details. The other pages show quests and tasks, the character and factions.
The hub displays skill ranks but does not spend skill points. Its Money page
lists the other online players and sends the entered amount to the selected one. The recipient
sees a "Money received" notice. Players without a stable character ID are not listed.
Merchants, dialogue and home terminals have their own windows.

### Windows, status bar and notices

All windows share one look. `rpg\ui\base.hpp` has the measures, panels, texts, lists and buttons for a new
window. The hub is in `hub.hpp`, the merchant menu and home terminals in `shop.hpp`, and the conversation,
interaction menu, home purchase and sleep screen in `windows.hpp`. The status bar with notices and
subtitles is in `hud.hpp`. The pictures are in `rpg\ui\images`. Arma shows `.paa` pictures
with sides that are powers of two (64, 128, 256, ...). Icons are white and get their colour from the
script. A new skill needs an entry in `RPG_skillIcons` (`teachers.sqf`) to show its own picture; without
one it shows a star. The overview has room for 12 skills, the Character page lists all of them.

`RPG_fnc_showNotice` shows a notice above the status bar, only on the client where it runs. The sound is
optional, a class of Arma's `CfgNotifications` or of `CfgSounds` in `description.ext`. It plays when the notice appears:

```sqf
["BRIDGE CLOSED", "Take the coast road.", "rpg\ui\images\lock_ca.paa", [0.92, 0.42, 0.34, 1], "Default"]
    remoteExecCall ["RPG_fnc_showNotice", _player];
```

The start and end of a quest and every change of an objective show a large banner to all players by themselves, so quest
code needs no notice for them. `RPG_fnc_announceQuest` (server) and `RPG_fnc_syncTaskPresentation` (client, objectives)
call `RPG_fnc_showQuestBanner`. How long banners stay is `RPG_questBannerSeconds` and `RPG_objectiveBannerSeconds` in
`general.sqf`. They are drawn on top of the open window. A new window needs its `idd` in the list in `RPG_fnc_refreshQuestBanner`.

## Command runner

`RPG_fnc_startCommandRunner` runs SQF files that are added to `debug_commands\` in the mission folder while the game
runs. It is a test tool, so mission code must not call it. Start it in the debug console (Esc menu, Local Exec):

```sqf
call RPG_fnc_startCommandRunner
```

It works only on the host and stays on until the mission ends. `terminate RPG_commandRunner` switches it off earlier. The
launcher parameter "No Pause" (`-noPause`) keeps the game running while another window is in front.

Every 5 seconds the runner looks for one file, named after the current UTC time without leading zeros:
`year-month-day_hour-minute-second.sqf`, such as `2027-1-1_17-18-5.sqf`. So a command is saved under a time a few seconds ahead
whose seconds are a multiple of 5. Files whose time has passed are never run. The file runs scheduled, so it can use `sleep`.

The log is the newest `Arma3_x64_*.rpt` in `%LOCALAPPDATA%\Arma 3`:

```text
18:17:55 [RPG command] START 2027-1-1_17-17-55
18:17:56 [RPG command] RESULT ["12:07",34,true]
18:17:56 [RPG command] END 2027-1-1_17-17-55
```

`RESULT` is the value of the last expression. Script errors and `diag_log` lines of the command are between `START` and
`END`, and the game also shows the errors on screen. Git ignores the folder, and its files can be deleted while
the game is closed. Rules and a ready script for agents are in `AGENTS.md` under "Running commands in the game".

## Vanilla medical baseline

The medical values in `rpg\config\medical.sqf` are:

- Non-explosive/bullet damage multiplier: `0.11`, with each per-hitpoint
  increment capped at `0.35`.
- Explosive damage multiplier: `0.25`, with each explosive hitpoint-damage
  increment capped at `0.6`.
- Downed threshold: `0.9`; the damage increment that would cross the threshold
  is rejected, and further damage is ignored while downed.
- Downed duration: `RPG_downedDurationSeconds`, plus
  `RPG_downedDurationIncreasePerStrengthRank * strengthRank` seconds.
- Revive distance: `3` metres.
- Damage after a revive: `0.5` (50% health).
- Health regeneration: after `10` seconds without damage, reduce damage by
  `0.05` every `5` seconds, plus 5% of that amount per Strength rank.

The handler classifies projectiles through `CfgAmmo`'s `explosive`,
`indirectHit`, and `indirectHitRange` values. Unrecognized or non-explosive
projectiles use the non-explosive multiplier. When a hit would take the overall,
head or body damage past the downed threshold, it is blocked before the engine
applies it and the player is downed instead. Arms and legs collect damage but
never down the player. No body part can be damaged past the downed threshold.

Falls, crashes and explosions inside a vehicle also down the player at once when
Arma itself counts them as lethal (unscaled damage of 1 or more). Bullets, and
explosions on foot, do not: their unscaled damage can be above 1 for a single hit,
so only the scaled damage counts. Damage therefore never kills a player outright,
whatever the source; only the bleedout timer does.

A player downed inside a vehicle is moved out once the vehicle is destroyed, or
is on the ground and nearly stopped, so that teammates can reach them.

Revives need no item. A downed player can self-revive only when no other player is up, so always in single
player, and in multiplayer when all players are downed or dead. `RPG_fnc_refreshReviveHoldActions` adds both hold
actions on each client, and `RPG_fnc_requestRevive` revives on the server as soon as the hold is complete. Bleedout
continues independently, and holding the revive action does not stop it.
