# RPG Systems Ideas

This document brainstorms systems that fit the existing server-authoritative,
saveable, multiplayer RPG foundation. It is deliberately implementation-focused:
systems should use SQF, the mission profile, existing interaction/dialogue
topics, the world-state hashmap and the dependency-free build process.

The systems are grouped by the work needed now, then the work needed later.
They should be added incrementally; no system should require a client mod or
external service.

## 1. Vehicle unlocks and ownership

### Recommended model

Use **catalog unlocks**, not permanent ownership of every purchased vehicle.
The player unlocks a vehicle class for its side/campaign. The unlocked class can
be requested from a garage tied to an owned house or a dedicated garage location.

Recommended server state:

```sqf
RPG_vehicleUnlocks = createHashMap; // characterId -> [className,...]
RPG_vehicleInstances = createHashMap; // garageVehicleId -> [className, position, direction, fuel, damage]
RPG_ownedGarageLocations = createHashMap; // houseId or garageId -> ownerCharacterIds
```

Two vehicle levels make sense:

1. **Owned unlock:** the player can buy that vehicle class.
2. **Deployed instance:** the player spawns or retrieves one actual vehicle.

### Implementable garage rules

- Garages offer only vehicles the character has unlocked.
- Up to a small number of vehicles are deployed at once.
- The garage refuses deployment while a spawn position is occupied.
- A requested vehicle is deducted or consumed according to configured rules.
- Despawn/return updates an instance record through a vehicle ID, not object ID.
- Destroyed instances use a repair timer or require a garage fee.
- Persistence stores class, garage, position/direction, fuel and damage.
- No live vehicle object is assumed to exist after a mission reload.

### Initial access design

- Start with one free civilian vehicle.
- Split land, sea and aircraft unlocks.
- Existing driving/piloting and seat-rank skills gate use separately from ownership.
- Garages can add skill requirements, faction requirements or nearby building
  requirements.

### Why this is preferable to an unique-instance-only system

Unique ownership is more believable for a campaign vehicle, but it creates
expensive edge cases: JIP ownership, destroyed vehicles, abandoned vehicles,
occupied vehicles, vehicle keys and every save. Catalog unlock plus limited
instances gives useful progression with a much smaller and more predictable
implementation.

## 2. House ownership

### Use a registry of purchasable buildings

Do not rely on random terrain building objects as ownership keys. Define
stationary bases in `init.sqf`, Eden or a config registry:

```sqf
// [houseId, objectOrMapMarkerName, purchasePrice]
["stratis_house_01", "rpg_house_stratis_01", 2500]
```

Persist the owner and property state server-side:

```sqf
RPG_ownedHouses = createHashMap; // houseId -> [ownerCharacterIds, spawnPoints, baseFeatures]
RPG_houseSupplies = createHashMap; // houseId -> [moneyCrate, medkits, ammo, inventory]
RPG_houseUnlocks = createHashMap; // houseId -> featureId
```

### Implementable house features

- Player can buy/lock/unlock a single house.
- Shared ownership for co-op party members.
- Persistent storage box with server-authoritative inventory.
- Respawn/return point for the owning characters.
- Fast-travel from house to another owned or allied house.
- Garage spawn pad for unlocked vehicles.
- Skill practice or sleeping/rest regeneration.
- Supply restock and mission preparation screen.
- Marker, key and access display in the Campaign Hub.

### Persistence rules

- Store only the house ID and durable contents/features.
- Rebind a marker and base objects to the Eden object or scripted helper position.
- Do not persist every door, AI and temporary prop created during a play session.
- Require a nearby interaction option at the house/door.
- Remove or lock property features when the owner disconnects or leaves the faction.

### Good first property scope

Start with 3-5 fixed houses:

- Small, inexpensive safehouse.
- Medium house with storage.
- Large house with garage and respawn.

This avoids scanning every building on the map, while still proving property
ownership and base systems.

## 3. Civilian goodwill

### Separate local and global goodwill

For a small mission, maintain two values:

- **Civilian goodwill:** one campaign-wide value.
- **Settlement goodwill:** a location/town/house-set value for later expansion.

Recommended campaign record:

```sqf
RPG_civilianGoodwill = 0; // -100..100
RPG_settlementGoodwill = createHashMap; // settlementId -> -100..100
RPG_goodwillTransactions = createHashMap; // transactionId -> [amount, reason]
```

### Implementable effects

- Merchant and teacher prices scale by goodwill tiers.
- Better goodwill unlocks rare civilian quests or cheaper safehouses.
- Poor goodwill makes a civilian refuse assistance or add a surcharge.
- Killing or damaging civilians applies a deduction through a server-side
  `Killed` handler.
- Completing a civilian quest adds goodwill with a deduped transaction ID.
- A player cannot gain unlimited goodwill by repeating one task; use cooldowns.

### Civilian kill penalties

- Record the killer only from server-authoritative `Killed` events.
- Friendly-fire or accidental vehicle hits should use a penalty tier.
- Separate a short penalty from a major/long cooldown.
- Inform the player without a large failure screen.
- Do not penalize civilians killed as scripted enemies or in generated quests
  unless quest code marks them as protected.

### Price formula

A simple implementation:

```sqf
private _multiplier = 1 - ((RPG_civilianGoodwill clamp [-100, 100]) / 400);
private _price = round (_basePrice * _multiplier);
```

This gives +/-25% around neutral goodwill. Add town or teacher-specific
modifiers only after settlement goodwill exists.

## 4. Faction alliances

### Existing foundation

The independent faction is the player's campaign faction. The existing
`RPG_factionReputation` hashmap can persist and synchronize BLUFOR/OPFOR
standing. Add only a few derived values:

```sqf
RPG_independentFaction = "independent";
RPG_factionRelations = createHashMap; // factionId -> "hostile", "neutral", "friendly", "allied"
RPG_alliedFaction = ""; // optional single all-faction alliance
```

### Initial mission relations

- Independent: hostile to BLUFOR and OPFOR.
- BLUFOR/OPFOR: start hostile to each other or retain normal Arma side relations.
- Completing storyline missions can improve reputation.
- A reputation threshold only unlocks a negotiated alliance mission.
- Alliances are not automatic solely at a number threshold.

### Suggested alliance progression

1. Hostile.
2. Neutral after completing trust missions.
3. Friendly after saving assets or handing over a key objective.
4. Allied after a final faction-choice mission.

### Gameplay effects

- Spawn a faction-specific quest giver or safe area.
- Stop them engaging independent units.
- Open faction merchants and equipment.
- Allow faction vehicles and gates.
- Add faction-colored HUD and map markers.
- Enable faction patrol support or limited reinforcements.
- Prevent or discourage simultaneous alliances if the factions remain at war.

### Recommended faction choice

For the first implementation, use **one alliance at a time**. The player can
choose BLUFOR or OPFOR. Switching alliance requires an explicit story consequence
and not just a reputation event. This is easier to explain and test than tracking
two independent alliance scores.

## 5. Merchants and player economy

The codebase already has server-authoritative money and a transaction ID pattern.
Merchants can reuse this with:

- Fixed merchant inventory.
- Category-specific stock.
- Refill timers.
- Faction and civilian-goodwill price modifiers.
- A buy/sell transaction UI.
- Character and campaign scope for the same or separate characters.

A merchant should be a dialogue topic or interaction handler, not a separate
scroll-menu action.

## 6. Loadouts and equipment unlocks

Implement a server-owned equipment catalog in the same style as vehicle unlocks:

- Weapon unlock skill gates.
- Attachment unlocks.
- Civilian or faction armor.
- Presets.
- Stored player loadouts.
- A locker in an owned house.

The existing skill system already provides the cheapest unlock primitive.

## 7. Inventory and supplies

Implement only a campaign inventory at first:

- Medical items.
- Quest items.
- Crafting components.
- Ammo/repair supplies.
- Character and house storage.
- Stack sizes and transaction IDs.

Quest items should initially be stable string IDs with no scene objects.
World pickup objects can carry those IDs through interaction args.

## 8. Crafting and field repairs

Crafting is implementable as one server transaction:

- Recipe ID.
- Required materials.
- Required skill rank.
- Required tool or workbench.
- Output item/vehicle-repair token.
- Deduped transaction ID.

The first recipe set can be:

- Vehicle field repair kits.
- Medical kits.
- Radio/battery supplies.
- Ammunition.
- Temporary armor plates.

## 9. Persistent home storage and base events

Extend house ownership with:

- Ammo/medical/repair crates.
- Base alarm status.
- Rest/respawn point.
- Garage.
- A small safehouse quest log.
- Periodic resupply based on server time.
- A "home is attacked" event only after patrol and threat systems exist.

## 10. Companion and support system

Companions are implementable as:

- Fixed named characters.
- Follow, hold, protect, vehicle and rest states.
- A single recruit record instead of a full companion AI framework.
- Dialogue topics for commands.
- Downed/revive integration.
- Persistence of recruited state and equipment, not exact AI waypoint state.

Start with one companion type and reuse vehicle, medical and dialogue functions.

## 11. Random encounters

Limit random encounters to lightweight server loops:

- Lost or injured civilian.
- Stranded vehicle.
- Roadside dispute.
- Trader convoy.
- Patrol observing a player.
- Small ambush at a defined landmark.
- Faction-specific activity.

Use a cooldown and a spawn budget. Avoid frequent combat or persistent world
state until markers and cleanup are reliable.

## 12. Contracts and bounty board

A bounty board can combine existing tasks and quests:

- One contract pool.
- A few active contracts.
- Region and difficulty.
- Target civilian/faction state.
- Bounty reward and reputation.
- Optional time limit.
- Refresh timer.

Generated contracts complement, not replace, handcrafted story missions.

## 13. Reputation by action

Extend faction reputation beyond quest completion:

- Rescue civilians.
- Destroy military assets.
- Return faction vehicles.
- Complete faction contracts.
- Donate supplies.
- Kill protected targets.

Every reputation change should use a deduped transaction ID. This prevents JIP
and reward replay from applying it twice.

## 14. Map knowledge and fast travel

The player can discover:

- Houses.
- Garages.
- Merchants.
- Teachers.
- Faction bases.
- Civilian settlements.
- Safe roads.

Fast travel can be limited to owned houses and allied bases. The map must block
travel during combat, dialogue or a vehicle state.

## 15. Player-driven faction war state

Track simple district control values:

```sqf
RPG_territoryControl = createHashMap; // zoneId -> independent/blu/opfor
RPG_patrolStrength = createHashMap;
```

Missions can change a zone only after a final success. Patrols and hostility
should read the value instead of being hard-coded per quest. This supports a
campaign that visibly progresses without reconstructing the whole map.

## 16. Housing contracts and taxes

Later, house ownership can include:

- Daily/weekly maintenance fee.
- A small passive reward for controlled property.
- Stationed personnel/guards.
- Supply restock.
- Property damage.
- Repair cost.

Keep this out of the first pass; it multiplies persistence and UI work.

## 17. Civilian jobs and repeatables

Repeatable jobs can use the same random civilian quest framework:

- Courier.
- Roadside repair.
- Local patrol.
- Delivery to a merchant.
- Cemetery or supply delivery.
- Recover missing tools.
- Escort a shopkeeper.

Use a job cooldown and a settlement-goodwill gate.

## 18. Skill-based world options

Reuse skill ranks to unlock system actions:

- Driving rank 2 unlocks vehicle gunner tasks.
- Strength rank 2 opens a blocked warehouse.
- Medical rank 2 improves field actions.
- Piloting rank 3 enables advanced aircraft.
- Repair rank 3 (currently vehicle repair trait) unlocks garage repairs.

The skill system should grant **actions**, not only numerical modifiers.

## 19. Field resource and survival state

Keep survival lightweight:

- Hunger/thirst only if mission UI and rest systems support it.
- Fuel, battery and vehicle damage already provide more interesting RPG pressure.
- Civilian quests can supply food, water or fuel.
- Disable the system for small casual missions if it creates repeatable chores.

## 20. Day and world event schedule

Use one server loop, not entity-specific timers:

- Merchant open/closed periods.
- Civilian wandering/work/rest windows.
- Random encounter cooldown.
- Settlement resupply.
- Patrol activity.
- Alliance victory events.

The existing single server loops are a good pattern.

## Suggested implementation order

### Phase 1: basic economy and ownership

1. Civilian goodwill and settlement goodwill.
2. Merchant price modifiers.
3. Vehicle catalog/unlock map.
4. One garage and three vehicle classes.
5. One or two fixed purchasable houses.

### Phase 2: bases and faction effects

1. House storage.
2. House respawn.
3. Garage tied to a house.
4. Faction reputation thresholds.
5. Independent/BLUFOR/OPFOR alliance mission chain.
6. Faction merchant and vehicle access.

### Phase 3: expanded RPG loop

1. Faction territory control.
2. Repeatable civilian contracts.
3. Player loadouts and equipment lockers.
4. Crafting recipes.
5. Companion support.
6. Random encounter controller.

### Phase 4: optional campaign polish

1. Taxes and maintenance.
2. Bounty board.
3. Map knowledge/fast travel.
4. World event schedule.
5. House/settlement attacks.
6. Territory patrol pressure.

## Persistence rules

Every new campaign system should define:

- Server-owned state map.
- Character scope versus campaign scope.
- Snapshot or world-state key format.
- JIP synchronization.
- Debounced save behavior.
- Reload behavior for objects.
- Cleanup policy.
- Active limit.
- Deduplication key for rewards and purchases.

This will keep each system separate and avoid direct state mutation on clients.

## Design rules

- Prefer small registries and explicit IDs.
- Build around the existing mission profile and internet-free environment.
- Use dialogue topics and interaction handlers for NPC/UI entry points.
- Recreate only stable entities and state, not every temporary object.
- Run server maintenance in one loop where possible.
- Mark engine behavior as untested until it is verified in Arma.
- Add systems only where the reward loop is visible to the player.
