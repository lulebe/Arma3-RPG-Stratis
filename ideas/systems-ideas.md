# RPG Systems Ideas

This document brainstorms systems that fit the existing server-authoritative,
saveable, multiplayer RPG foundation. It is deliberately implementation-focused:
systems should use SQF, the mission profile, existing interaction/dialogue
topics and the dependency-free build process.

The systems are grouped by the work needed now, then the work needed later.
They should be added incrementally; no system should require an
external service or any mod beyond the required CBA_A3 and Enhanced Movement.

Parts that are built are left out here and described in `docs\systems-overview.md`.

## 1. Vehicle unlocks

Vehicle unlocks are built, see "Merchants and equipment unlocks" and "Homes" in
`docs\systems-overview.md`. They could be extended with:

- One free civilian vehicle at the start.
- Separate land, sea and aircraft unlocks.
- Skill or faction requirements for vehicles at the home terminal.

## 2. Homes

Buyable homes are built: registered in Eden, bought once for the whole campaign, with map
markers, fast travel, vehicle, gear and ammunition terminals, and beds. See "Homes" in
`docs\systems-overview.md`.

### Additional property state

Persist property state server-side:

```sqf
RPG_houseSupplies = createHashMap; // houseId -> [moneyCrate, medkits, ammo, inventory]
RPG_houseUnlocks = createHashMap; // houseId -> featureId
```

### Implementable house features

- Persistent storage box with server-authoritative inventory.
- Respawn/return point.
- Fast-travel to an allied house.
- Skill practice or rest regeneration.
- Supply restock and mission preparation screen.

### Persistence rules

- Store only the house ID and durable contents/features.
- Rebind a marker and base objects to the Eden object or scripted helper position.
- Do not persist every door, AI and temporary prop created during a play session.
- Require a nearby interaction option at the house/door.

## 3. Civilian goodwill

Campaign-wide goodwill is built: errands raise it, killing civilians lowers it, and it changes
the prices of civilian merchants. See "Civilian goodwill" in `docs\systems-overview.md`.

### Settlement goodwill

A location/town/house-set value for later expansion, next to the campaign-wide one.

Recommended campaign record:

```sqf
RPG_settlementGoodwill = createHashMap; // settlementId -> -100..100
```

### Implementable effects

- Teacher prices scale by goodwill tiers.
- Better goodwill unlocks rare civilian quests or cheaper homes.
- Poor goodwill makes a civilian refuse assistance or add a surcharge.
- Damaging civilians, not only killing them, applies a deduction.
- Do not penalize civilians killed as scripted enemies or in generated quests
  unless quest code marks them as protected.

### Price modifiers

Add town or teacher-specific modifiers only after settlement goodwill exists.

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

Merchants are built: dialogue topics open a purchase window with categories, per-player
unlocks and goodwill prices. See "Merchants and equipment unlocks" in
`docs\systems-overview.md`. They could be extended with:

- Faction price modifiers.
- Character and campaign scope for the same or separate characters.

## 6. Loadouts and equipment unlocks

The gear catalog and the weapon skill gates are built, see "Merchants and equipment unlocks" and
"Character progression and money" in `docs\systems-overview.md`. Still possible:

- Civilian or faction armor.
- Presets.
- A locker in an owned house.

## 7. Inventory and supplies

Implement only a campaign inventory at first:

- Medical items.
- Quest items.
- Crafting components.
- Ammo/repair supplies.
- Character and house storage.
- Stack sizes.

Quest items should initially be stable string IDs with no scene objects.
World pickup objects can carry those IDs through interaction args.

## 8. Crafting and field repairs

Crafting is implementable as one server transaction:

- Recipe ID.
- Required materials.
- Required skill rank.
- Required tool or workbench.
- Output item/vehicle-repair token.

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
- A small home quest log.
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

## 14. Map knowledge and fast travel

The player can discover:

- Houses.
- Merchants.
- Teachers.
- Faction bases.
- Civilian settlements.
- Safe roads.

Fast travel to owned homes is built and refused while in a vehicle. It could be extended to allied
bases and blocked during combat.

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

Use a settlement-goodwill gate.

## 18. Skill-based world options

Skill ranks already gate vehicle seats, weapons, drones and vehicle repair. Reuse them to unlock
more system actions:

- Strength rank 2 opens a blocked warehouse.
- Medical rank 2 improves field actions.
- Piloting rank 3 enables advanced aircraft.
- Driving or piloting rank 3 (currently vehicle repair trait) unlocks repairs at homes.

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

### Phase 1: basic economy

1. Settlement goodwill.

### Phase 2: bases and faction effects

1. House storage.
2. House respawn.
3. Faction reputation thresholds.
4. Independent/BLUFOR/OPFOR alliance mission chain.
5. Faction merchant and vehicle access.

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
3. Map knowledge and fast travel to allied bases.
4. World event schedule.
5. House/settlement attacks.
6. Territory patrol pressure.

## Persistence rules

Every new campaign system should define:

- Server-owned state map.
- Character scope versus campaign scope.
- Snapshot format for newly persisted state.
- JIP synchronization.
- Debounced save behavior.
- Reload behavior for objects.
- Cleanup policy.
- Active limit.

This will keep each system separate and avoid direct state mutation on clients.

## Design rules

- Prefer small registries and explicit IDs.
- Build around the existing mission profile and internet-free environment.
- Use dialogue topics and interaction handlers for NPC/UI entry points.
- Recreate only stable entities and state, not every temporary object.
- Run server maintenance in one loop where possible.
- Mark engine behavior as untested until it is verified in Arma.
- Add systems only where the reward loop is visible to the player.
