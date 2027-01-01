# RPG Systems Ideas

This document brainstorms systems that fit the existing server-authoritative,
saveable, multiplayer RPG foundation. It is deliberately implementation-focused:
systems should use SQF, the mission profile, existing interaction/dialogue
topics and the dependency-free build process.

The systems are grouped by the work needed now, then the work needed later.
They should be added incrementally; no system should require an
external service or any mod beyond the required CBA_A3 and Enhanced Movement.

Parts that are built are left out here and described in `docs\systems-overview.md`.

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
