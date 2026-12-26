# Quest Authoring

This guide covers the current quest package and runtime contract. The builder
copies quest SQF into the campaign; it does not load an Eden `mission.sqm` as a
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
    init.sqf            (optional)
    audio\              (optional voice files for dialogue, .ogg/.wav/.wss)
```

Voice files are copied by the build and played from dialogue with
`[questId, "file.ogg"] call RPG_fnc_questAudio` (see the Dialogue system in
`runtime-api.md`). Conversations, documents and other interactions are set up
from `init.sqf` with `RPG_fnc_addDialogueTopic` / `RPG_fnc_addInteractionOption`.
Copy the templates from `quest-template`, edit the manifest, and replace
`quest.sqf` with Eden's **Export as SQF** output. Run `build.cmd` before opening
the combined mission. Generated files under `rpg\generated` are build output;
do not edit them directly.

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
    { "id": "pickup", "layer": "pickup", "trigger": "" }
  ]
}
```

`requires` contains quest IDs that must be completed. `minProgress` is the
minimum campaign progress. Rewards are non-negative whole numbers.
`briefing` is optional, single-line text shown in the Operations page, with a
maximum length of 120 characters.
`allowCancel` is optional and defaults to `false`. Set it to `true` to show a
Campaign Hub cancel button for active instances of this quest. Canceling is final.
All online players with a stable character ID receive the configured XP and
money rewards when the quest completes. There is no per-quest reward policy.

## Eden authoring

The 3den Enhanced and Eden Agency mods are recommended for editing. Players need
only CBA_A3 and Enhanced Movement, so a quest must not depend on any other mod.
See [Mods](../README.md#mods) for links.

1. Do not place a Player or Playable unit in the quest scenario. Keep all units
   on AI control; otherwise Eden can add `selectPlayer` to the export.
2. Put the entry-area trigger in a bootstrap layer. Its variable name must be
   unique and follow `RPG_quest_<questId>_<suffix>`.
3. Put trigger-bound NPCs, groups, and props in separate layers. Keep each AI
   group and its waypoints together in its spawn layer.
4. Put assets needed before entering the main area (for example, a pickup
   vehicle) in their own layer. Give that layer an empty `trigger` for immediate
   creation, or a separate quest-prefixed trigger if it should be deferred.
5. In `spawnSets`, use the exact exported Eden layer name tested by the
   `_layerWhiteList` check (for example, `"bootstrap"` or `"[def] main"`).
   An empty trigger means the layer is spawned when the quest starts. A named
   trigger means it is spawned after that trigger activates.
6. Configure trigger activation and conditions in Eden. The runtime preserves
   the trigger's original condition/activation statements and appends the RPG
   spawn callback. The trigger must activate on the server (use a multiplayer
   trigger mode such as Any Player).
7. Export as SQF. The builder rejects `selectPlayer` and checks declared layer
   IDs and trigger names, but it does not prove that arbitrary SQF is safe or
   that the export behaves correctly.

The bootstrap layer is not an implicit free-standing "area definition": it is
spawned at quest start. Keep only the trigger and truly immediate bootstrap
assets in it. The main layer is deferred until the trigger condition is met.
Optional pickups can spawn at quest start or have their own trigger, so the
quest need not be all-or-nothing.

## Runtime API

Quest lifecycle functions should run on the server:

```sqf
["rescue_contact"] call RPG_fnc_startQuest;
["rescue_contact"] call RPG_fnc_completeQuest;
["rescue_contact"] call RPG_fnc_failQuest;
```

`RPG_fnc_startQuest` is server-only. For player interaction, put a quest-giver
NPC in the persistent campaign mission, or create one from the quest's
`init.sqf` (preferred, so the quest stays self-contained), and register the quests it offers:

```sqf
[this, ["lurpg_quest_stratis_kh1"]] call RPG_fnc_registerQuestGiver;
```

Players near the giver can interact with it (hold action); each quest it offers is a
dialogue topic "Operation: <name>" where the NPC says the manifest `briefing` and
the player accepts or declines (see the Dialogue system in `runtime-api.md`). The
server then applies the normal quest
state, prerequisite, and campaign-progress checks. Topics
are runtime state; registering from `init.sqf` recreates them on every start. The quest's initial spawn sets
are created when accepted; trigger-bound sets still wait for their own triggers.

A main-mission trigger can start a quest instead by calling the server-only
function from its activation code:

```sqf
if (isServer) then {
  ["lurpg_quest_stratis_kh1"] call RPG_fnc_startQuest;
};
```

Completion and failure are also server-side operations.

Other current server APIs:

```sqf
["rescue_contact", "contact_rescued", [true, 2]] call RPG_fnc_setQuestCheckpoint;

[
  "rescue_contact_contact",
  "Find the contact",
  "Search the village for the informant.",
  "assigned",
  [5000, 5000, 0],
  "campaign",
  ""
] call RPG_fnc_setTask;

["rescue_contact_contact"] call RPG_fnc_removeTask;
["rescue_contact_found", "Contact found", "The informant is safe."]
  call RPG_fnc_addJournalEntry;
["rescue_contact_found"] call RPG_fnc_removeJournalEntry;
```

Task states accepted by `RPG_fnc_setTask`: `assigned`, `succeeded`, `failed`,
and `canceled`. Scopes are `campaign` or `character`; character scope requires
the owner character ID. Journal entries use the same scopes.

`RPG_fnc_setQuestCheckpoint` stores `[stageId, data]` for an active quest. Keep
`data` serializable and small (arrays, strings, numbers, booleans); deep type
validation and a size limit are not yet enforced. Checkpoint whenever a
meaningful irreversible stage/choice changes.

### Init script

An optional `init.sqf` is the quest's entry point into the campaign. The builder
copies it to the generated quest folder and the server runs it once at every
mission start, after saved active quests were restored. It runs even when the
quest is not active, so it is the place to attach quest offers to NPCs, or to wait for
conditions such as another quest finishing.

```sqf
params ["_questId"];   // this quest's ID; runs on the server, scheduled
```

Each quest's script runs in its own scheduled thread, so `sleep` and
`waitUntil` are allowed and one quest's script cannot block another's. Because it
runs on every start (including after loading a save), make it idempotent: check
`RPG_questStates` before creating anything. States are `available`, `active`,
`completed`, `failed`, and `canceled`. Failed, completed and canceled quests
cannot be started again (after a failure the players reload a savegame). Canceled
means the offer was declined or the active quest was canceled from the Campaign Hub.
These states are saved, so scripts can wait for them.

```sqf
params ["_questId"];

// Reveal the giver only after another quest was completed.
waitUntil { sleep 5; (RPG_questStates getOrDefault ["intro_quest", ""]) isEqualTo "completed" };
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "available") exitWith {};

private _giver = createAgent ["C_man_1", [1234, 5678, 0], [], 0, "NONE"];
[_giver, [_questId]] call RPG_fnc_registerQuestGiver;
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

Passing `false` as the fourth argument makes the offer accept-only:

```sqf
[_document, _questId, "Mission order", false] call RPG_fnc_addQuestOfferTopic;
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

Other uses: create a trigger that calls `RPG_fnc_startQuest` automatically,
place a pick-up vehicle that must exist before the quest area is entered, or
register teachers. An Eden "Export as SQF" file also works as `init.sqf` (it is
rejected if it contains `selectPlayer`). Objects created here are not tracked or
cleaned up by the framework. Keep names unique per quest (prefix them with the
quest ID). See `quest-template\init.sqf`.

### Resume script

An optional `resume.sqf` is copied into the generated quest folder. On restore,
the server executes it as:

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

`RPG_fnc_failQuest` and `RPG_fnc_completeQuest` both clean up the assets returned
by the Eden export for every spawn set tracked by the framework. A failed quest
also clears its checkpoint and stays `failed`: it cannot be restarted, players
reload a savegame instead. A quest that fails to start because of a technical
error (spawn set or trigger problem) returns to `available`. Server-side quest
logic may call:

```sqf
["rescue_contact"] call RPG_fnc_cleanupQuest;
```

Cleanup only knows about assets returned and tracked by the exported spawn
script. Assets created by custom code outside that export need their own cleanup
logic. Because completion also cleans up, anything a player must keep using after
the quest (e.g. a reward vehicle) must be created by custom code, not the Eden export.

Quest code is trusted executable SQF. Review downloaded packages before
building; manifest validation is not a security sandbox.
