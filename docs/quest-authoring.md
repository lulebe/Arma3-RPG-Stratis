# Quest Authoring

This guide covers the current quest package and runtime contract. The mission
runs quest SQF straight from the quest folder; it does not load an Eden `mission.sqm` as a
sub-mission.

## Package layout

Create one folder per quest under `quests`, with a folder name matching the
manifest `id`:

```text
quests\
  rescue_contact\
    quest.json
    quest.sqf
    resume.sqf          (optional)
    init.sqf            (optional: offers the quest)
    steps.sqf           (optional: runs the quest step by step)
    audio\              (optional voice files for dialogue, .ogg/.wav/.wss)
```

Voice files are played from dialogue with
`[questId, "file.ogg"] call RPG_fnc_questAudio` (see the Dialogue system in
`runtime-api.md`). Conversations, documents and other interactions are set up
from `init.sqf` with `RPG_fnc_addDialogueTopic` / `RPG_fnc_addInteractionOption`.
Copy the templates from `quest-template`, edit the manifest, and replace
`quest.sqf` with Eden's **Export as SQF** output. Run `build.cmd` before opening
the combined mission. It checks every quest and writes `rpg\generated\questRegistry.sqf`, which is
build output; do not edit it directly. Run it again after a change to `quest.json` or `quest.sqf`, and
after adding or removing `init.sqf`, `steps.sqf` or `resume.sqf`. Changes inside those three scripts and
in `audio\` need no build.

Example manifest:

```json
{
  "id": "rescue_contact",
  "name": "Rescue the Contact",
  "briefing": "Find the missing contact and bring them safely back to the resistance.",
  "requires": [],
  "minProgress": 0,
  "progressReward": 1,
  "xpReward": 100,
  "moneyReward": 250,
  "allowCancel": true,
  "spawnSets": [
    { "id": "bootstrap", "layer": "bootstrap", "trigger": "" },
    {
      "id": "main",
      "layer": "[def] main",
      "trigger": "RPG_quest_rescue_contact_area"
    },
    { "id": "pickup", "layer": "pickup", "trigger": "" },
    { "id": "reinforcements", "layer": "reinforcements", "trigger": "manual" }
  ]
}
```

`requires` contains quest IDs that must be completed. `minProgress` is the
minimum campaign progress. Rewards are non-negative whole numbers.
`briefing` is optional, single-line text shown in the Operations page, with a
maximum length of 120 characters.
`allowCancel` is optional and defaults to `false`. Set it to `true` to show a
Campaign Hub cancel button for active instances of this quest. Canceling is final.
`simpleKillQuest` is optional and defaults to `false`; see [World layers](#world-layers).
All online players with a stable character ID receive the configured XP and
money rewards when the quest completes. There is no per-quest reward policy.

## Eden authoring

The 3den Enhanced and Eden Agency mods are recommended for editing. Players need
only CBA_A3 and Enhanced Movement, so a quest must not depend on any other mod.
See [Mods](../README.md#mods) for links.

1. Do not place a Player or Playable unit in the quest scenario. Keep all units
   on AI control; otherwise Eden can add `selectPlayer` to the export.
2. Put the entry-area trigger in a bootstrap layer. Its variable name must be
   unique and follow `RPG_quest_<questId>_<suffix>`. The trigger of a [world layer](#world-layers) can be in any
   layer, so a quest with only world layers needs no bootstrap layer.
3. Put trigger-bound NPCs, groups, and props in separate layers. Keep each AI
   group and its waypoints together in its spawn layer. A spawned group faces the way its
   leader faces in Eden.
4. Put assets needed before entering the main area (for example, a pickup
   vehicle) in their own layer. Give that layer an empty `trigger` for immediate
   creation, or a separate quest-prefixed trigger if it should be deferred.
5. In `spawnSets`, use the exact exported Eden layer name tested by the
   `_layerWhiteList` check (for example, `"bootstrap"` or `"[def] main"`).
   An empty trigger means the layer is spawned when the quest starts. A named
   trigger means it is spawned after that trigger activates. `"manual"` means it is
   spawned only when quest code asks for it (see [Spawning layers](#spawning-layers)).
   Put every object in a layer: the build warns about layers without a spawn set and
   objects outside any layer, because they never spawn. Leave out `spawnSets` entirely
   to spawn the whole export at the start. A layer that is needed before the quest starts is
   spawned from `init.sqf` (see [Before the quest starts](#before-the-quest-starts)).
6. Configure trigger activation and conditions in Eden. The runtime preserves
   the trigger's original condition/activation statements and appends the RPG
   spawn callback. The trigger must activate on the server (use a multiplayer
   trigger mode such as Any Player).
7. Export as SQF. The builder rejects `selectPlayer` and checks declared layer
   IDs and trigger names, but it does not prove that arbitrary SQF is safe or
   that the export behaves correctly. Characters exported as agents with Eden Agency leave
   their empty Eden groups in the export; the runtime deletes every group without units when the layer spawns.

The bootstrap layer is not an implicit free-standing "area definition": it is
spawned at quest start. Keep only the trigger and truly immediate bootstrap
assets in it. The main layer is deferred until the trigger condition is met.
Optional pickups can spawn at quest start or have their own trigger, so the
quest need not be all-or-nothing.

## Spawning layers

| `trigger` in `spawnSets` | The layer spawns |
| --- | --- |
| `""` | when the quest starts |
| `"RPG_quest_<questId>_<suffix>"` | when that Eden trigger activates |
| `"manual"` | when you call `RPG_fnc_spawnQuestSet` |

Spawn a manual layer from any server code, using the spawn set's `id` (not the layer name):

```sqf
["rescue_contact", "reinforcements"] call RPG_fnc_spawnQuestSet;
```

This works while the quest is `available` or `active`, and does nothing once it has ended. Calling it twice is
safe; the layer spawns once. When the call returns, the Eden variable names of that layer can be used. Spawned layers are recorded in
the save, come back after loading, and are removed 30 seconds after the quest ends
(`RPG_questCleanupDelay`), except [kept objects](#kept-objects). In an Eden trigger,
put the call in "On Activation" and tick "Server Only".

`steps.sqf` can wait for any layer, whichever way it is spawned:

```sqf
[_questId, "main"] call RPG_fnc_waitForQuestSet;
// The units of "main" exist here, also after a restart.
```

If you write a `resume.sqf`, it must recreate layers with `RPG_fnc_spawnQuestSet`, or this
wait never ends.

### Before the quest starts

A layer that is needed before the quest starts, such as the quest giver and their house or a trigger that
starts the quest, is spawned at the top of `init.sqf`:

```sqf
[_questId, "station"] call RPG_fnc_spawnQuestSet;
```

`init.sqf` runs at every mission start, so the layer comes back each time. Once the quest has ended the call does
nothing and the layer is gone. Give everything that should stay for good, also people, the init line for
[kept objects](#kept-objects).

Eden triggers in such a layer work at once, not only when the quest starts. A trigger named in `spawnSets` is connected to
its layer only when the quest starts, so do not spawn that trigger earlier unless its layer is a [world layer](#world-layers).

## World layers

A layer normally exists only while its quest is active. Add `"world": true` to a spawn set to put
the layer into the world whatever the quest's status, so players can find an outpost and attack
it before anyone asked them to:

```json
"simpleKillQuest": true,
"spawnSets": [
  { "id": "main", "layer": "main", "trigger": "RPG_quest_rescue_contact_area", "world": true }
]
```

The set needs a named trigger, and that trigger alone decides when the layer appears: its area,
activation, condition and timeout from Eden all count, with or without an active quest. The build
copies them from the export, so it does not matter which layer the trigger is in, or whether that layer has a
spawn set. The copy is always repeatable and does not run the trigger's "On Activation"
code. A condition must also work before the quest has started, so use no variables of the quest.
The Eden trigger itself never spawns a world layer; only the copy does. If `steps.sqf` uses the trigger by its
variable name, put it in a bootstrap layer with an empty `trigger`, so that it exists while the quest runs.

- **Spawns** when the trigger activates. Nothing else brings it into the world.
- **Is removed**, except [kept objects](#kept-objects), when the trigger is no longer active and every player is more than
  `RPG_worldDespawnMargin` (100 m) outside its area and away from its living enemies, unless
  the quest is active. Whoever was killed stays dead when the layer spawns again; survivors are
  back at their Eden positions. Vehicles that players drove away stay with them.
- **Is cleared** when all its enemies are dead (units of a side hostile to Independent). This is
  saved for good. A cleared layer does not spawn again, except without its enemies for an active
  quest, so that its other objects exist. Partial losses are kept in Arma savegames, but a new
  mission start brings those enemies back.
- **Starting the quest** takes over the layer as it is, including enemies that are already dead.
- **When the quest ends** the layer stays until the players have left. After `completed` it never
  returns; after `canceled` it stays part of the world.
- **Eden triggers inside the layer** sleep until the quest starts.

Set the quest's `simpleKillQuest` to `true` when clearing the place is all there is to do. The quest then runs
without any script:

- It starts by itself when players enter the area, which is when the trigger of one of its world layers activates.
- Ambient civilians sometimes tell players about it (`RPG_civilianTipChance`). That starts it early, so that its task
  shows the place. They mention only quests whose prerequisites are met.
- It shows a task with a map marker while it is active, unless it has a `steps.sqf`.
- It completes with its rewards as soon as all its world layers are cleared, also when the enemies were shot
  from outside the area.

While prerequisites are missing it does not start. If the place was cleared by then, it completes once they are
met. A canceled quest does not start again and gives no rewards. An NPC can still offer the quest
to players who have not been there yet.

Such a quest needs only the `quest.json` above and an export with the enemies and the trigger in one layer. Leave
the trigger's "On Activation" empty.

For anything more, leave `simpleKillQuest` out and check in `steps.sqf`:

```sqf
waitUntil {sleep 2; [_questId, "main"] call RPG_fnc_isQuestSetCleared};
```

This is also true when the place was cleared before the quest started. It works for every spawn
set, but only world layers remember it after a restart.

`waitForQuestSet` does not tell you that players reached a world layer, because the layer can
already exist when the quest starts. Test the trigger area instead:

```sqf
waitUntil {sleep 1; (allPlayers findIf {_x inArea RPG_quest_rescue_contact_area}) >= 0};
```

Things that must always be there, such as tents and walls, belong in the main mission. Things that should
appear with the layer and then stay are [kept objects](#kept-objects).

## Kept objects

Objects of a layer disappear with it. To keep one in the world for good, put this in its init field:

```sqf
this setVariable ["RPG_keepAfterQuest", true];
```

It works for props, buildings, vehicles, people and objects with "Simple Object" ticked, in world layers and normal
layers. The object appears when its layer first spawns and then stays, however the quest
ends. It comes back after loading an Arma savegame and after a new mission start, there as it is in Eden:
its init field runs again, and damage and movement are forgotten. Destroyed objects and dead people do not come back.
After the quest has ended, `init.sqf` can still use its kept objects by their Eden variable names.

With "Simple Object" ticked, check that the line is in the exported `quest.sqf`; if not, untick it. Whether Arma
savegames restore simple objects is untested.

The campaign save knows the object by its ID in `quest.sqf`. After a new export with different IDs, an object
that was already kept is missing on the next mission start.

## Dynamic simulation

The mission turns Arma's dynamic simulation on for every AI group, also for groups that scripts
create, so it does not matter whether it is ticked in Eden. A frozen group does nothing until a
player comes within the engine's distance, by default 500 m for infantry (Eden: Attributes >
Performance). Aircraft, drones and `L_ambiDrive` traffic are left out.

**Groups that must move while no player is near**, such as a convoy or attackers that start far
away, need an exception. Put this in the init field of the group or one of its units:

```sqf
this setVariable ["RPG_noDynamicSimulation", true];
```

For ground vehicles with a crew, also tick Dynamic Simulation on the vehicle in Eden. The engine
does not accept it for a vehicle that already has a crew.

## Hunting enemies

Arma's own AI fires from where it stands: by default a group stays in formation around its leader, and
a leader without waypoints does not move. The mission changes this for every AI group of a side
hostile to a player, wherever the group comes from. No setting in Eden is needed.

- **Start:** a soldier of the group sees a player within 100 m, or a player hits, kills or narrowly
  misses one of them from up to 250 m away. Hearing shots is not enough, and groups do not alert each
  other, so a fight does not pull in the next outpost.
- **Hunt:** soldiers who see a player run forward in short stretches and shoot in between, up to 10 m
  from the player. The others search around the last place they know of.
- **End:** they give up after 60 seconds without seeing a player or being shot at, or at once when the
  player is downed, dead or in the air and they see nobody else. Players more than 250 m from the place
  where the hunt started do not count. The group then goes back there, or to its waypoints.

The numbers are in `rpg\config\enemies.sqf`.

**Groups that must stay in place**, such as a guard at a gate, need an exception. Put this in the init
field of the group or one of its units:

```sqf
this setVariable ["RPG_noHunt", true];
```

It counts for the whole group, so give a guard their own group if the others should hunt. Crews and
gunners always stay in their seats, soldiers with the AI feature `PATH` or `MOVE` turned off do not move, and
groups set to `CARELESS` or to never fire do not hunt.

## Quest dialogue

Give an NPC a conversation by listing its nodes. The first node starts it, and every answer
names the node that follows:

```sqf
[RPG_quest_rescue_contact_npc, _questId, "talk", "Are you the contact?", [
    ["start", "Who sent you?", [
        ["The resistance.", "friend"],
        ["Hand over the papers.", "threat"],
        ["Nobody. Goodbye.", ""]
    ]],
    ["friend", ["Finally.", "They are watching the road."], [
        ["Who is watching?", "who"],
        ["Then let's go.", "leave"]
    ]],
    ["who", "A patrol. Four men.", [
        ["Let me ask something else.", "friend"],
        ["Then let's go.", "leave"]
    ]],
    ["threat", "Guards! Over here!", [], {
        ["rescue_contact", "reinforcements"] call RPG_fnc_spawnQuestSet;
    }],
    ["leave", "Lead the way.", [], {
        ["rescue_contact", "completed"] call RPG_fnc_setQuestStatus;
    }]
]] call RPG_fnc_addQuestDialogueTopic;
```

A node is `[id, lines, answers, code]`; `answers` and `code` are optional.

- **lines:** one text, or a list. For a voice file use a list entry
  `[text, [_questId, "file.ogg"] call RPG_fnc_questAudio, seconds]`.
- **answers:** `[label, nextNodeId, condition]`. `""` as the next node ends the conversation,
  `"__menu"` goes back to the NPC's topic menu.
  An answer may lead back to an earlier node. `condition` is optional code; the answer is
  hidden while it returns false.
- **no answers:** the conversation closes after the lines.
- **code:** runs before the answers are shown, or after the conversation has closed if there
  are none. Complete the quest only in a node without answers.

To offer a quest in your own words, use one node without answers whose code sets the quest to `active`. Do not add answers to
accept or refuse: whoever asks gets the quest, and can cancel it in the Campaign Hub if `allowCancel` is `true`.

Code and conditions get `params ["_npc", "_player", "_args"]`. Local variables of the script
such as `_questId` do not exist inside them. Pass values as the sixth argument, after the
nodes, or write the quest ID out as above. A seventh argument is a condition that
hides the whole topic while it returns false.

Remove a topic that should not be repeated:

```sqf
[_npc, "rescue_contact", "talk"] call RPG_fnc_removeQuestDialogueTopic;
```

When a quest is canceled or fails, all its topics disappear by themselves, from everyone. After `completed` they stay,
so remove the ones that no longer fit.

Topics are not saved. Add them inside their step in `steps.sqf`, so they return after a
restart, and use `RPG_fnc_setQuestCheckpoint` to remember choices. For anything
nodes cannot express, pass a code block instead of the list and use `RPG_fnc_dialogueSay` and
`RPG_fnc_dialogueAsk` (see the Dialogue system in `runtime-api.md`).

For people who only talk in passing, without a conversation, see
[Ambient dialogue](runtime-api.md#ambient-dialogue). A [speech](runtime-api.md#speeches) plays once when
players get close. As a step with its own task it is not repeated after a restart:

```sqf
if !("funeral" in _doneTasks) then {
    [_questId, "funeral", "Attend the funeral", "Go to the graveyard.", RPG_quest_funeral_pastor, "move"]
        call RPG_fnc_addQuestTask;
    [RPG_quest_funeral_pastor, [
        ["We are gathered here today.", [_questId, "pastor1.ogg"] call RPG_fnc_questAudio, 4],
        ["He was a good man.", [_questId, "pastor2.ogg"] call RPG_fnc_questAudio, 3.5]
    ], 60, 25] call RPG_fnc_registerAmbientSpeech;
    [RPG_quest_funeral_pastor] call RPG_fnc_waitForAmbientSpeech;
    [_questId, "funeral", "succeeded"] call RPG_fnc_setQuestTaskState;
};
```

`RPG_quest_funeral_pastor` is the pastor's variable name in Eden. If their layer does not spawn at the
start of the quest, wait for it first with `RPG_fnc_waitForQuestSet`.

`quest-template\steps.sqf` shows the whole flow.

## Quest status

Every quest has one status, shared by all players and saved with the campaign:

| Status | Meaning | Can change to |
| --- | --- | --- |
| `available` | Not started yet. Every quest begins here; it may still be locked by `requires` or `minProgress`. | `active` |
| `active` | Running. Layers, tasks and checkpoints only work now. | `completed`, `failed`, `canceled` |
| `completed` | Done. Everyone online got the rewards, and quests that require this one unlock. | final |
| `failed` | Lost. No rewards; players must reload a savegame to try again. | final |
| `canceled` | Given up without failing: the quest was canceled in the Campaign Hub, or quest code ended it. No rewards. | final |

One server function changes it, and one reads it:

```sqf
["rescue_contact", "completed"] call RPG_fnc_setQuestStatus;   // "active", "completed", "failed", "canceled"

if ((["rescue_contact"] call RPG_fnc_getQuestStatus) isEqualTo "active") then { /* ... */ };
```

Quests offered by an NPC become `active` by themselves as soon as the NPC has told a player about them. Ending a quest
closes its open tasks at once and removes its spawned layers 30 seconds later. Changes that are not allowed do nothing
and are written to the RPT log. `allowCancel` only controls the Hub button, not quest code.

## Tasks

Tasks appear in the normal Arma logbook and as a marker on the map for all players, including
those who join later or respawn. They are saved, and players see a banner when a task is new, changes or ends.
A quest can have any number of tasks. Use **one task per step**:

```sqf
[_questId, "find", "Find the contact", "Search the village.", "village_marker", "search"]
    call RPG_fnc_addQuestTask;

// The step is done, the next one starts:
[_questId, "find", "succeeded"] call RPG_fnc_setQuestTaskState;
[_questId, "escort", "Bring them home", "Drive the contact to the base.", [4500, 6700, 0], "move"]
    call RPG_fnc_addQuestTask;
```

Move the marker of a task when the step stays the same but the place changes:

```sqf
[_questId, "find", _newPosition, "They moved to the harbor."] call RPG_fnc_updateQuestTask;
```

| Server function | Arguments |
| --- | --- |
| `RPG_fnc_addQuestTask` | `[questId, taskId, title, description, destination, type]` |
| `RPG_fnc_updateQuestTask` | `[questId, taskId, destination, description, title]`; `nil` or `""` keeps the old value |
| `RPG_fnc_setQuestTaskState` | `[questId, taskId, state]` |
| `RPG_fnc_getQuestTaskState` | `[questId, taskId]`, returns `""` when there is no such task |
| `RPG_fnc_removeQuestTask` | `[questId, taskId]`, deletes it without a notification |

- **taskId:** any name without colons, unique within the quest.
- **destination:** a position, an object, a map marker name, or `[]` for no marker. An object only gives
  its current position; the marker does not follow it.
- **type:** the icon, for example `move`, `meet`, `talk`, `search`, `attack`, `defend` or
  `destroy`. Optional.
- **state:** `assigned` (open), `succeeded`, `failed` or `canceled`.

Task states and the quest status are separate: finishing the last task does not complete the
quest, so call `RPG_fnc_setQuestStatus` too. When the quest ends, tasks that are still open
become `succeeded`, `failed` or `canceled` to match. About 10 seconds after a quest is
completed, all its tasks are removed from the logbook. Tasks of a failed or canceled quest stay
until the next mission start.

`addQuestTask` ignores tasks that already exist, so an unfinished step can safely run again after a
restart. Call `updateQuestTask` only from code that runs once, such as dialogue, or it moves the
marker back.

Players follow one task at a time. When it is done, the game switches to an open one; they can
pick another in the logbook.

## Order of execution

All quest code runs on the server, always in the same order: `init.sqf`, then the start layers, then
`steps.sqf`. This is true for a new quest and for one that comes back from a save, so `steps.sqf` can use
everything that `init.sqf` created without checking for it.

At every mission start, with a new or a saved campaign:

1. The campaign NPCs of `agents.sqf` are created.
2. The [kept objects](#kept-objects) of ended quests come back.
3. The `init.sqf` of **every** quest runs, each to its end. The saved quest statuses can already be read.
4. Every quest that was active in the save comes back: its layers (or `resume.sqf`), its triggers, then its
   `steps.sqf`.
5. The kept objects of all other quests come back.
6. Quests can start. A start that `init.sqf` or a trigger asked for earlier happens now.
7. [World layers](#world-layers) begin to appear.

When a quest starts, at step 6 or later in the game:

1. The status becomes `active`.
2. Layers with an empty `trigger` spawn.
3. The Eden triggers for the other layers are connected.
4. `steps.sqf` runs.

Loading an Arma savegame starts none of this again; running scripts continue where they were.

Because step 3 waits for each `init.sqf`, code there cannot use `sleep` or `waitUntil`; Arma reports an error
and skips the wait. Put code that waits in a `spawn`, see [Init script](#init-script). Such a `spawn` runs
beside everything else and has no place in this order. Do not rely on the order of quests among each other.

## Steps and loading

`steps.sqf` holds what happens while the quest runs. It starts when the quest becomes `active`
and is stopped when the quest ends. Finished tasks are its entry points:

```sqf
params ["_questId", "_doneTasks"];   // _doneTasks is [] when the quest just started

if !("reach" in _doneTasks) then {
    [_questId, "reach", "Reach the village", "Drive there.", "village_marker", "move"] call RPG_fnc_addQuestTask;
    [_questId, "main"] call RPG_fnc_waitForQuestSet;
    [_questId, "reach", "succeeded"] call RPG_fnc_setQuestTaskState;
};
if !("contact" in _doneTasks) then {
    // add the task and the dialogue; the dialogue sets the task to "succeeded"
    [_questId, "contact"] call RPG_fnc_waitForQuestTask;
};
[_questId, "completed"] call RPG_fnc_setQuestStatus;
```

What happens on loading depends on how the game is loaded:

| | Arma savegame | New mission start with a saved campaign |
| --- | --- | --- |
| Scripts | continue where they were, including `waitUntil` | all start from the top |
| `init.sqf` | not run again | runs in full, for every quest |
| `steps.sqf` | not run again | runs for active quests, with the finished tasks in `_doneTasks` |
| Layers | as they were | spawned ones are created new: dead enemies return, also those of finished steps |
| Status, tasks, checkpoint | as they were | restored |

`_doneTasks` holds every task that is not open, including failed and canceled ones; use
`RPG_fnc_getQuestTaskState` to tell them apart. An unfinished step runs again from its
beginning, so keep steps short, and give each one a task. Store anything else a step needs to
remember with `RPG_fnc_setQuestCheckpoint` and read it from
`RPG_questCheckpoints getOrDefault [_questId, ["", []]]`.

## Campaign NPCs

The NPCs of `agents.sqf` exist before any quest code runs: `init.sqf`, `steps.sqf`, `resume.sqf`, the init
fields in quest layers and world layers, on a new campaign and on a restored one. Use them directly by their
Eden variable name, without waiting:

```sqf
private _victor = RPG_lu_npc_victor;
```

- If an NPC could not be created, or `agents.sqf` takes longer than 30 seconds, the mission starts anyway. The
  RPT log then names the missing NPC and its variable is `objNull`, so a quest that needs it cannot continue.
- These variables exist only on the server, where all quest files run. Code that you send to players with
  `remoteExec` must get the NPC as an argument.
- This does not cover NPCs in quest layers. They exist once their layer has spawned, see
  [Spawning layers](#spawning-layers).

## Runtime API

For player interaction, put a quest-giver
NPC in the persistent campaign mission, or create one from the quest's
`init.sqf` (preferred, so the quest stays self-contained), and register the quests it offers:

```sqf
[this, ["lurpg_quest_stratis_kh1"]] call RPG_fnc_registerQuestGiver;
```

Players near the giver can interact with it (hold action); each quest it offers is a
dialogue topic "Operation: <name>" where the NPC says the manifest `briefing`, and then the
quest is active (see the Dialogue system in `runtime-api.md`). The
server applies the normal quest
state, prerequisite, and campaign-progress checks. Topics
are runtime state; registering from `init.sqf` recreates them on every start. The quest's initial spawn sets
are created at that moment; trigger-bound sets still wait for their own triggers.

A main-mission trigger can start a quest instead by calling the server-only
status function from its activation code:

```sqf
if (isServer) then {
  ["lurpg_quest_stratis_kh1", "active"] call RPG_fnc_setQuestStatus;
};
```

If the trigger fires while the mission is still starting, the quest starts as soon as the campaign NPCs
exist and saved quests are restored.

Completion and failure are also server-side operations.

Other current server APIs:

```sqf
["rescue_contact", "contact_rescued", [true, 2]] call RPG_fnc_setQuestCheckpoint;
```

`RPG_fnc_setQuestCheckpoint` stores `[stageId, data]` for an active quest. Keep
`data` serializable and small (arrays, strings, numbers, booleans); deep type
validation and a size limit are not yet enforced. Checkpoint whenever a
meaningful irreversible stage/choice changes.

### Init script

An optional `init.sqf` is the quest's entry point into the campaign. The
server runs it once at every
mission start, before any `steps.sqf` (see [Order of execution](#order-of-execution)). It runs even when the
quest is not active, so it is the place to spawn layers that are needed [before the quest starts](#before-the-quest-starts) and to
attach quest offers to NPCs.

```sqf
params ["_questId"];   // this quest's ID; runs on the server, unscheduled
```

It cannot wait, so put code with `sleep` or `waitUntil` in a `spawn`. It starts in a
fresh world every time, so nothing it creates can exist already; only check the quest's status where the
script should do different things for it. States are `available`, `active`,
`completed`, `failed`, and `canceled`. Failed, completed and canceled quests
cannot be started again (after a failure the players reload a savegame). Canceled
means that the active quest was canceled from the Campaign Hub or by quest code.
These states are saved, so scripts can wait for them.

```sqf
params ["_questId"];

if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "available") exitWith {};

// Reveal the giver only after another quest was completed.
[_questId] spawn {
    params ["_questId"];
    waitUntil { sleep 5; (["intro_quest"] call RPG_fnc_getQuestStatus) isEqualTo "completed" };

    private _giver = createAgent ["C_man_1", [1234, 5678, 0], [], 0, "NONE"];
    [_giver, [_questId]] call RPG_fnc_registerQuestGiver;
};
```

`registerQuestGiver` is a convenience wrapper that attaches the exact quest IDs
passed to that source. It is not a global quest catalog and does not offer every
available quest. For a custom label, use:

```sqf
[
    _giver,
    _questId,
    "Ask about the missing courier"
] call RPG_fnc_addQuestOfferTopic;
```

Quest offer topics work on non-humans too: documents, vehicles and props are
valid source objects. They add the normal "Interact" dialogue interaction. A quest
script can also call `_source` through a custom interaction handler and then
`[_source, _player] call RPG_fnc_startDialogue` to open the same offer directly.

For further or final dialogue attached to an existing quest, use
`RPG_fnc_addQuestDialogueTopic`. It takes the source, quest ID, topic ID, label,
handler and args. It also works on a non-NPC object.
Quest code adds and removes the topic at the appropriate campaign stage; the
framework automatically displays and removes the sphere with that topic.

The generic `RPG_fnc_addDialogueTopic` accepts the same quest ID as an optional
seventh argument if you prefer not to use the quest wrapper. Quest code should
register/remove it according to the dialogue stage.

Other uses: create a trigger that starts the quest with `RPG_fnc_setQuestStatus`,
place a pick-up vehicle that must exist before the quest area is entered, or
register teachers. An Eden "Export as SQF" file also works as `init.sqf` (it is
rejected if it contains `selectPlayer`). Objects created here are not tracked or
cleaned up by the framework. Keep names unique per quest (prefix them with the
quest ID). See `quest-template\init.sqf`.

### Resume script

Most quests need only `steps.sqf`. Use a resume script to control which layers come back.

An optional `resume.sqf` controls the restore. The server executes it as:

```sqf
[_questId, _checkpoint, _savedSpawnSetIds] call _resumeCode;
```

`_checkpoint` is `[stageId, data]` or `["", []]`; `_savedSpawnSetIds` lists sets
that were recorded as spawned before the save. The script must safely recreate
only the required state and be idempotent. It should recreate and bind required
triggers; the framework calls its normal trigger-binding pass afterward. Do
not assume local script variables, event handlers, or live AI behavior survived.
Without `resume.sqf`, the generic fallback recreates start sets and previously
spawned trigger sets, which may reset their world state.

## Failure and cleanup

`RPG_questCleanupDelay` (30 seconds) after a quest ends with any status, the server cleans up the assets returned
by the Eden export for every spawn set tracked by the framework, except [world layers](#world-layers),
which stay until the players have left, and [kept objects](#kept-objects). A failed quest
also clears its checkpoint and stays `failed`: it cannot be restarted, players
reload a savegame instead. A quest that fails to start because of a technical
error (spawn set or trigger problem) returns to `available`. Server-side quest
logic may call:

```sqf
["rescue_contact"] call RPG_fnc_cleanupQuest;
```

That call works at once, without the delay.

Cleanup only knows about assets returned and tracked by the exported spawn
script. Assets created by custom code outside that export need their own cleanup
logic. Because completion also cleans up, anything a player must keep using after
the quest (e.g. a reward vehicle) must be a [kept object](#kept-objects) or be created by custom code.

Quest code is trusted executable SQF. Review downloaded packages before
building; manifest validation is not a security sandbox.
