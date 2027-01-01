# AGENTS.md

Orientation for AI agents (and humans) working on this repository. Read this
first, then the docs listed at the bottom.

## What this is

An Arma 3 mission (`RPG.Stratis`, an `mpmissions` folder) that is one
continuous open-world RPG campaign for co-op and single player. The model is a
Ghost Recon-style campaign (story missions, side quests) plus RPG systems:
money, merchants, faction alliances, character progression and skills, and
multiple ways to play.

Key design decision: **every quest is authored as its own small scenario in the
Eden editor**, exported with Eden's "Export as SQF", and a **build script
combines all quests into this single mission**. Players can drop new quest
folders in and rebuild to assemble their own campaign.

## Hard constraints and decisions

- **Required mods: CBA_A3 and Enhanced Movement.** The host and every player need
  both. `L_ambiDrive` calls CBA functions directly. 3den Enhanced and Eden Agency
  ("3DEN Agency" on the Workshop) are only recommended for editing; runtime code
  must not depend on them. Do not add other mod dependencies. Workshop links are
  in `README.md`.
- **No build tools for end users to install.** The build tool is PowerShell
  (`build.ps1`, launched by `build.cmd`) because it runs on any Windows machine
  without installing Python/Node/etc. Do not introduce Python or other runtimes
  into the build. A Rust/Go binary would be the only acceptable alternative.
- **The user trusts clients.** Cheat-resistance is not a goal. Still, state is
  server-authoritative for consistency, and clients ask the server to change it.
- **Co-op and single player must both work.** Single-player and hosted games
  run the server in the player's own process: `remoteExecutedOwner` is `0` for
  local calls and `remoteExecCall` to the server may not behave as for a
  dedicated server. Server-local code paths call functions directly when
  `isServer`. (This was the cause of a single-player revive bug.)
- **Target modes: single player and player-hosted co-op with up to 4 players.**
  Dedicated servers are not a target. Fix clear multiplayer bugs, but do not add
  complexity or cost for problems that are only suspected.
- **Only lightly tested in single player.** Multiplayer is untested, and the agent
  environment has no Arma of its own. Code is statically checked; treat engine-behaviour
  claims as unverified and flag them, or check them in LuLeBe's game ("Running commands in the game").
- Keep quests isolated from each other (limited active quests, tracked assets,
  cleanup on fail) and keep resource usage low (deferred spawning, lightweight
  agents, a single loop instead of per-entity threads).

## Layout

```text
build.ps1 / build.cmd        The compiler. Validates quests and generates the registry.
description.ext              CfgFunctions (every runtime function), CfgRemoteExec allowlist, UI classes.
initServer.sqf               Server start: loads config + registry, inits quest system, civilians, L_ambiDrive.
agents.sqf                   Paste target for the Eden Agency export: merchants, teachers and other NPCs as agents. Run by RPG_fnc_createNpcs.
initPlayerLocal.sqf          Client start: client state vars, asks the server for character data, HUD, medical/skill init.
initPlayerServer.sqf         Unused: the engine skips it for joining players while CfgRemoteExec is a whitelist.
onPlayerRespawn.sqf          Multiplayer respawn: moves the player to the closest respawn_point marker or owned home, restores the gear, re-adds actions and restarts unit loops on the new body.
mission.sqm                  Eden mission; four playable slots in one group, with RPG_characterId = stratis_operator_1 to stratis_operator_4.
rpg\config.sqf               Loads the settings files below with #include. Holds no settings itself.
rpg\config\*.sqf             All tuning constants: general, medical, enemies, skillEffects, teachers (RPG_skillDefinitions, prices), civilians, homes, weather, merchants.
rpg\functions\fn_*.sqf       Runtime functions, called as RPG_fnc_<name>.
rpg\ui\                      All windows, included by description.ext: shared look (base.hpp), Campaign Hub (hub.hpp), merchant and home terminals (shop.hpp), smaller windows (windows.hpp), status bar, notices and subtitles (hud.hpp), pictures (images\*.paa).
rpg\generated\               BUILD OUTPUT (questRegistry.sqf). Never edit.
quests\<id>\                 Authored quests: quest.json, quest.sqf, optional init.sqf, steps.sqf, resume.sqf, audio\ (voice files).
quest-template\              Starting files for a new quest.
L_ambiDrive\                 Third-party ambient road traffic by LAxemann (github.com/LAxemann/L_ambiDrive); config in L_ambiDrive\config.sqf. Its code is changed here, see docs\systems-overview.md; do not replace it with a fresh copy.
docs\                        systems-overview.md, runtime-api.md, quest-authoring.md.
```

## Build and verify

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\build.ps1
```

Run this after changing any quest folder or `build.ps1`. (Calling `.\build.ps1`
directly is blocked by the default execution policy; `build.cmd` wraps the
command above.) The build fails loudly on invalid manifests. There is no test
suite and no SQF linter. After edits, do static checks:

- Every `class X {};` in `CfgFunctions` (`description.ext`) needs
  `rpg\functions\fn_X.sqf`, and every new function must be declared there.
- Remote calls must be allowed in `CfgRemoteExec`; keep that allowlist tight.
  `RPG_fnc_startQuest` is deliberately not remote-callable.
- Search for stale references when removing a feature (it has been done for
  `rewardPolicy`, damage constants, etc.).

## Running commands in the game

`RPG_fnc_startCommandRunner` lets an agent run SQF in LuLeBe's running game and read the output. It is a test tool:
off in every mission until the host switches it on, server only, and never to be added to `CfgRemoteExec` or called
from mission code. Tested in single player.

**Run only harmless commands: read values, check conditions, log things.** Nothing that changes the campaign, because
it is saved on its own within seconds (money, XP, quests, reputation, unlocks, homes, gear, moving or harming the
player), unless LuLeBe asks for it. LuLeBe may be playing at that moment.

1. The runner must be on: LuLeBe starts the mission, presses Esc and runs `call RPG_fnc_startCommandRunner` in the debug
   console (Local Exec), again after each mission start. Arma needs the launcher parameter "No Pause" (`-noPause`), or it
   stops while another window is in front. The log has `[RPG command] runner on` after the last `Mission directory:` line.
2. Run this in the device shell, with both folders connected (`RPG.Stratis` and `AppData\Local\Arma 3`):

   ```bash
   cd "$HOME/mnt/RPG.Stratis"
   id=$(date -u -d @$(( ($(date +%s) + 7) / 5 * 5 )) +%-Y-%-m-%-d_%-H-%-M-%-S)
   log=$(ls -t "$HOME/mnt/Arma 3"/Arma3_x64_*.rpt | head -1)
   cat > "debug_commands/$id.new" <<'SQF'
   [count agents, keys RPG_questStates]
   SQF
   mv "debug_commands/$id.new" "debug_commands/$id.sqf"
   for i in $(seq 30); do sleep 1; grep -q "\[RPG command\] END $id" "$log" && break; done
   sed -n "/\[RPG command\] START $id/,/\[RPG command\] END $id/p" "$log"
   ```
3. Between `START` and `END` are `RESULT` (the value of the last expression, over several lines if it is long), script errors with their
   line, and your own `diag_log` lines. No output means that the runner is off, the game was paused or loading, or the time was missed: try once more.

The file name is a UTC time, a few seconds ahead and a multiple of 5 seconds, and the game looks for each name only at that time.
Do not reuse or edit a command file: Arma keeps files it has read locked for a while, and for a while does not see a file
that was missing when it first looked. The folder `debug_commands\` is ignored by git.

Commands run scheduled, on the host, who is the server and a player at once, so `player` is LuLeBe. A new version of a function
needs a new mission start.

## Architecture in brief

**Quest pipeline.** `quests\<id>\quest.json` is the manifest (id, name,
briefing, requires, minProgress, progressReward, xpReward, moneyReward,
spawnSets). `quest.sqf` is the Eden export. The mission runs all quest files, voice files included, straight from
`quests\<id>\`; nothing is copied. `RPG_fnc_spawnQuestSet` deletes exported groups that have no units (agents
leave them behind). The builder checks the quests and emits
`rpg\generated\questRegistry.sqf`, an array of positional records:
`[id, name, requires, minProgress, progressReward, xp, money, scriptPath,
spawnSets, resumePath, briefing, initPath, allowCancel, stepsPath, simpleKillQuest]`. A spawn set is
`[id, layer, trigger, worldTrigger]`; `worldTrigger` is `[]` unless it is a world layer, else
`[position, area, activation, condition, timeout]`. **If you change the record shape,
update the builder and every `select N` consumer** (`fn_startQuest`,
`fn_spawnQuestSet`, `fn_bindQuestTriggers`, `fn_activateQuestTrigger`,
`fn_resumeActiveQuests`, `fn_runQuestInitScripts`, `fn_registerQuestGiver`, `fn_getQuestStartProblem`, `fn_giveCivilianTip`,
client code).

**Spawn sets.** A manifest spawn set is `{ id, layer, trigger }`. `layer` is an
Eden **layer name string** from the export whitelist check (e.g. `"bootstrap"`,
`"[def] main"`). An empty `trigger`
spawns when the quest starts; a named trigger (placed in the bootstrap layer)
spawns that set when a player enters it; `"manual"`
sets spawn only through `RPG_fnc_spawnQuestSet` (`RPG_fnc_waitForQuestSet` waits for any set). That function works
while the quest is available or active, so `init.sqf` uses it for what is needed before the start; the end of the quest removes it, `RPG_questCleanupDelay` later. The export is called with a named
layer whitelist, which is how the runtime spawns one Eden layer at a time. A set with `"world": true`
exists without an active quest: `RPG_fnc_updateWorldSets` spawns it through a copy of its Eden trigger, removes it when players have left,
and marks it `"cleared"` when its enemies are dead; `cleanupQuest` leaves it alone. The same function starts a `simpleKillQuest` quest when that trigger is active, so such a quest needs no bootstrap layer, `init.sqf` or trigger code. Objects and people with `RPG_keepAfterQuest` outlive their layer (`RPG_keptQuestObjects`, `RPG_fnc_restoreKeptObjects`). Do not put
player units in a quest export (`selectPlayer` is rejected).

**Quest lifecycle.** States: `available`, `active`, `completed`, `failed`,
`canceled`. Completed, failed and canceled are all final for authored quests: they
stay in `RPG_questStates`, are saved, and the quest cannot be offered or started
again. Players never accept or decline: a quest that was offered is active at once, so do not add such answers to quest
dialogue. A quest is canceled from the Campaign Hub (if `allowCancel`) or by quest code.
Runtime civilian quests are the exception: their records are deleted when they end. Server-only: `RPG_fnc_startQuest`, `cancelActiveQuest`,
`completeQuest`, `failQuest`; quest code uses `RPG_fnc_setQuestStatus` / `getQuestStatus`, which wrap them.
Quest tasks use `RPG_fnc_addQuestTask` / `updateQuestTask` / `setQuestTaskState` (records in `RPG_taskRecords`,
key `task:<questId>:<taskId>`); replace records, never mutate them in place, because the client
compares them. Quests are offered by explicitly attached object topics
(`RPG_fnc_registerQuestGiver` or `RPG_fnc_addQuestOfferTopic` -> `dialogueQuestOffer`
-> `startQuest`) or may be started by quest author code in `init.sqf`. In-progress
and final quest dialogue use `RPG_fnc_addQuestDialogueTopic`; quest code adds and
removes that topic (`RPG_fnc_removeQuestTopics` removes all of them when a quest is canceled or fails), and the automatic quest sphere follows topic registration.
Rewards always go to all online players with a character ID (no reward policy).

**Start order.** One thread in `RPG_fnc_initQuestSystem` starts all quest code: `RPG_fnc_createNpcs` runs
`agents.sqf` and waits for it, then the kept objects of ended quests are restored, then every `init.sqf` runs to its end, then
saved active quests (layers, triggers, `steps.sqf`) and the other kept objects are restored, then `RPG_questsReady` is set, then world layers run. Before `RPG_questsReady`, `startQuest`
refuses and `setQuestStatus` delays a start. So the order is always `init.sqf`, layers, `steps.sqf`, for new and restored
quests. Quests rely on it and must not wait or check for campaign NPCs or for what their `init.sqf` creates. Keep
"Order of execution" in `docs\quest-authoring.md` in sync.

**init.sqf (optional, per quest).** Runs on the server at every mission start, before any `steps.sqf`, with
`params ["_questId"]`. It spawns layers that are needed before the quest starts, attaches quest-offer topics to NPCs or creates a trigger. It runs
unscheduled, so code that waits (for another quest, for example) goes in a `spawn`.

**steps.sqf (optional, per quest).** The running quest's logic. `RPG_fnc_runQuestSteps` spawns it with
`[_questId, _doneTasks]` when the quest starts (`[]`) and when a mission start restores it (IDs of
finished tasks). `RPG_fnc_stopQuestSteps` terminates it when the quest ends.

**Persistence and sync.** The server owns campaign state (quest states,
checkpoints, tasks, faction reputation, character records),
saves it debounced via `RPG_fnc_markCampaignDirty`,
and pushes snapshots to clients (also for JIP). Characters are keyed by a
stable `RPG_characterId` object variable. Character records are named hashmaps
(`xp`, `level`, `skillPoints`, `money`, `skills`, `gear`). Use the character-record
get/set/new helpers; do not add positional `select`/`set` access for fields.
`RPG_fnc_initPlayerGear` runs on each client: it puts on the saved `gear` and then records changes every
`RPG_gearCheckSeconds`. It records only `RPG_gearUnit`, so the default gear of a new body is never saved.
Arma savegames restore variables and scripts; `RPG_fnc_onSavegameLoaded` writes the loaded state to the
campaign save and repairs the rest. Use `time`, not `diag_tickTime` or `serverTime`, for timers that
must survive a savegame, and keep "handler added" marks for UI on the control itself.
Compatibility with previous code layouts or saved states is not a requirement.
Do not add migration, legacy fallback, dual-format or conversion logic solely
to preserve old development builds. Keep snapshot and save formats simple and
current-only; incompatible states should be rejected or reset according to the
repository's existing validation behavior.

**Economy and skills.** Money changes go through `RPG_fnc_adjustMoney` on the
server; it directly adds or subtracts the character balance and rejects overdraft.
Server code uses `RPG_fnc_addMoney` / `removeMoney`. Players send money from the Hub's Money page:
`RPG_fnc_requestMoneyTransfer` takes the sender from the requesting machine and calls `RPG_fnc_transferMoney`,
which must stay out of `CfgRemoteExec`. Skill points are spent only with teacher
NPCs (`RPG_fnc_registerSkillTeacher`), never in the Hub. Skill effects
(vehicle seat gating, weapon gating, fatigue) live in the skill-system
functions; ranks: driving/piloting 1 = driver/pilot (boats need none), 2 = gunner/commander,
3 = repairs vehicles (`addRepairAction`); drones 1 = small, 2 = ground, 3 = large aerial; endurance
makes stamina drain slower; strength reduces damage taken and speeds up health regeneration;
weapons 1 = rifles, 2 = machine guns, 3 = sniper rifles; explosives 1 = grenades, 2 = charges and mines,
3 = launchers; air strike (`callAirStrike` on the client, `launchAirStrike` on the server) 1 = small charge, 2 = faster and shorter cooldown, 3 = bigger charge;
supply drop (`callSupplyDrop`, `orderSupplyDrop` on the client, `launchSupplyDrop` on the server) 1 = kits and magazines, 2 = rockets and explosives,
3 = unlocked vehicles; scavenger (`addSearchAction`, `requestBodySearch`) 1 = money, 2 = ammunition, 3 = weapon unlocks; negotiator
(`getMerchantPrice`, `getQuestMoney`, `getHomePrice`) 1 = merchants, 2 = errands, 3 = homes and goodwill. Skills with a key share
`initSkillKeys` and `prepareSkillCall`. `getSkillRank` needs the character ID when the server asks. Static weapons use the
machine gun or launcher rank. `RPG_fnc_getWeaponSkill` returns the `[skillId, rank]` a weapon class needs.

**Interaction.** Objects get a short Arma hold action (`RPG_interactHoldSeconds`, 0.25 s) through
`RPG_fnc_addInteractionOption`; no custom interaction hotkey or CBA is used.
Options live in the public variable `RPG_interactions`. Add options on the server with
`RPG_fnc_addInteractionOption` (handler gets `[object, player, args]`, e.g. a
document's quest ID). Do not add new `addAction` scroll-menu entries for NPCs.

**Dialogue.** NPCs get topics via `RPG_fnc_addDialogueTopic` (runtime-only,
re-registered from quest `init.sqf`); handlers are scheduled server scripts using
`RPG_fnc_dialogueSay` / `dialogueAsk` / `endDialogue`, or a node list run by `RPG_fnc_dialogueTree`. Session state is a hashmap
on NPC and player (`RPG_dialogueSession`); the server broadcasts UI events to
`RPG_fnc_dialogueClientEvent` (initiator: `RPG_DialogueMenu` dialog; others: HUD
subtitles; voice via `playSound3D`, files from `quests\<id>\audio\`). Both parties
are protected during a conversation (`protectDialogueUnit`); the NPC is held in place, the player only by the open dialog. The NPC turns to the
player in `setDir` steps (`faceDialoguePlayer`). `animateTalking` moves lips and plays talking animations or gestures during every line. There is no
Esc/force-cancel or distance watchdog, so offer `RPG_fnc_dialogueEndOption` in option lists. Skill teaching and
quest offers are prebuilt handlers; `RPG_fnc_npcIntroduction` (init field) sets what an NPC says once, in the first conversation with any player; skill prices are `RPG_skillCosts` in `rpg\config\teachers.sqf`
(definitions are `[id, maxRank]`) and follow civilian reputation. All client->server dialogue
input goes through `RPG_fnc_dialogueChoose`, which revalidates against the
session's current options. Ambient dialogue has no session: `RPG_fnc_ambientSay` shows one line in the chat
log of nearby players, and one server loop (`RPG_fnc_initAmbientDialogue`) plays the lines of
`RPG_fnc_registerAmbientDialogue` and starts one-time speeches (`RPG_fnc_registerAmbientSpeech`). `playSound3D` is global by default; client code that runs on several
machines must pass `true` as its ninth argument (local).

**Medical.** A casual downed/revive system in `fn_initMedicalUnit.sqf`: damage
is scaled and capped, a lethal hit becomes a "downed" state (damage must never
kill a player outright; only the bleedout timer does), a hold action
revives (by a teammate, or by yourself when no other player is up; no item is needed), and health regenerates slowly. Tunables are in
`rpg\config\medical.sqf`.

**Weather.** One server loop (`RPG_fnc_startWeatherCycle`) changes the weather gradually every hour;
sleeping restarts it. The engine runs only one scripted fog or cloud change at a time, so do not
overlap `setFog` and `setOvercast` transitions.

**Vehicle spawn points.** Eden Game Logics call `RPG_fnc_registerVehicleSpawn` with an array of
vehicle classes (land, air or boats). It only records them, so it is safe before the config
loads. One server loop in `RPG_fnc_initVehicleSpawns` removes left-behind vehicles and refills
the points.

**UI.** All windows use the measures and classes of `rpg\ui\base.hpp`. `rpg\ui\hub.hpp` defines the Campaign Hub dialog (Overview, Operations,
Character, Factions and Money pages) on a 160 x 100 unit canvas that looks the same for every
screen shape and interface size; each page owns an idc range listed in `RPG_fnc_refreshRpgMenu`.
`HUB_UNIT` scales all windows. `rpg\ui\hud.hpp` defines the status bar, in the bottom right corner
because Arma's chat and squad bar are at the bottom left. Messages to the player
go through `RPG_fnc_showNotice`, not `hint` or `systemChat`; the map covers notices, so only messages for the open map use the chat.
Everything about quests and objectives shows as a large banner instead (`RPG_fnc_announceQuest`, `RPG_fnc_showQuestBanner`), the one thing wanted in the middle of the screen. A button needs an
`idc`, or it gets no mouse input. User feedback has been
consistent: **big text, minimal margins/padding, playful game look, nothing in
the screen centre, no "website" feel**. Avoid aligning text with spaces; use
real controls.

**Ambient civilians.** `RPG_fnc_initCivilians` runs a single server loop that
spawns up to `RPG_civilianMaxCount` lightweight agent civilians near players out of
sight, makes some wander between houses, despawns far ones, and
flags a share of standing ones as quest sources with a generic interaction
floating sphere. Their jobs are intentionally **not** linked to authored
quests, except that some civilians tell players about an open `simpleKillQuest` quest, which starts it (`RPG_fnc_giveCivilianTip`). `RPG_fnc_populateCivilians` does the spawning; Eden area markers named `civ_block...` keep
civilians and `L_ambiDrive` spawns out. Civilians start talking at once, without a topic menu (a topic with the label `""`). Standing civilians can offer runtime quest families (donation, message
delivery, dropped-bag return, nearby location scout, lost relative, witnesses, dispute, escort, medicine, buried
suitcase, car return; the last seven have one `RPG_fnc_start...Quest` each) through the existing
dialogue and interaction systems.
Runtime civilian quests are not recreated from world state after load; active
runtime IDs and their runtime checkpoints/tasks are cleared when an active
save is restored.
`RPG_fnc_persistCivilian` and `RPG_fnc_endCivilianPersistence` keep the giver of an active
quest in place until completion, cancellation or failure.
Existing savegame-loaded civilian units are detected and remain until normal
distance maintenance removes them unless explicitly made persistent.
A single mission-wide `EntityKilled` handler applies
`RPG_civilianReputationPenalty` to civilian reputation when a player kills a
civilian; it does not install per-civilian triggers.
Quest-offer and quest-dialogue topics use the generic interaction system.
Markers appear and disappear with interaction options, never with direct marker calls. `RPG_fnc_colorInteractionMarker` makes
them yellow, or purple above merchants and teachers with nothing new to say.

**Dynamic simulation.** `RPG_fnc_updateDynamicSimulation` turns it on for every AI group each
`RPG_worldTickSeconds`, except aircraft, drones, `L_ambiDrive` traffic and groups with the variable
`RPG_noDynamicSimulation`. Script-made AI that must act far from players needs that variable.

**Hunting enemies.** `RPG_fnc_updateHunting` runs in the same loop. A group that sees a hostile player nearby or is
shot at by one leaves its post and hunts that player with one `doMove` per soldier, then returns. It never tells other
groups, so nearby outposts stay out. Settings are in `rpg\config\enemies.sqf`. `RPG_noHunt` on a group or one of its
units is the exception. Do not fix passive enemies in quest files.

## Keep code simple

Write the code for the mission as it is, not for every way it could be broken. The author knows what is in
their quests, and a script error in the RPT log that names the missing thing is better than code that hides it.

- **Do not check for things that are always there.** An object with an Eden variable name exists once its layer has
  spawned, `agents.sqf` NPCs exist before any quest code, and `init.sqf` has finished before `steps.sqf` starts. Use the
  variable directly: no `missionNamespace getVariable [..., objNull]`, no `isNull` or `isNil` guard, no search for a
  substitute, no log message for the case that the author deleted it.
- **Do check for what really happens in play:** the player cancels the quest, a unit dies, a player leaves, a saved quest continues
  halfway. If such a check is not obvious, say in a comment which situation it is for.
- **Do not work around the framework in a quest file.** If a quest needs a ready flag, a wait for another script, or
  an index into `RPG_questDefinitions`, then a function is missing or the start order is wrong. Fix it there, so that the quest needs one call.
- **Do not repeat what is already done:** settings from the Eden export, a condition that an earlier check covers, a loop
  that sets the same value again.

```sqf
// Wrong: the operator is in the layer that was spawned one line earlier.
private _operator = missionNamespace getVariable ["my_quest_operator", objNull];
if (isNull _operator) then { /* search the layer for a person */ };
if (isNull _operator) exitWith {diag_log "The layer needs the operator."};
_operator disableAI "MOVE";

// Right:
my_quest_operator disableAI "MOVE";
```

## Conventions

- SQF style: `params` entries use a name plus a default only, never a third
  data-type array (for example use `["_unit", objNull]`, not
  `["_unit", objNull, [objNull]]`); early `exitWith` guards,
  `isServer` checks at the top of server functions, no multiple-space
  alignment. Prefix all globals and functions with `RPG_`.
- New runtime function: create `rpg\functions\fn_name.sqf`, add
  `class name {};` to the right `CfgFunctions` category, and add a
  `CfgRemoteExec` entry only if it must be called remotely.
- Tunables go in the fitting file in `rpg\config\`, each with a short comment on its
  purpose. Both server and clients compile them through `rpg\config.sqf`
  (`initServer.sqf`, `initPlayerLocal.sqf`); a new settings file needs an `#include` there.
- Never hand-edit `rpg\generated`. Re-run the build.
- Keep docs in sync with code: update `docs\` when behaviour or APIs change, and the tutorial for players in
  `rpg\functions\fn_addBriefing.sqf` when a rule it explains changes.
- Make surgical changes; do not refactor unrelated code.

## Status and open work

Implemented: build system, quest lifecycle, spawn sets/triggers, quest givers,
per-quest init scripts, persistence/JIP sync, tasks, XP/levels/skills,
money, sending money between players, skill teachers, Hub and HUD, medical, ambient civilians, civilian runtime
quests and markers, saved player gear, per-player vehicle/gear merchant unlocks, and purchasable
homes with map markers, merchant and teacher map markers after the first talk, fast travel, gear, ammo and vehicle terminals, and beds that skip time.

Not yet built: faction effects. Unlocked items are free to take from a home, with no cost per use; ammunition
is paid per piece. Merchant, teacher and quest-giver NPCs are meant to be agents: they are
authored in a separate scenario with registration calls in their init fields, exported with
Eden Agency and pasted into `agents.sqf`. Do not overwrite a pasted export. Each playable
slot needs its own `RPG_characterId`. Slots without a player stay empty, never AI: `disabledAI` in
`description.ext` for multiplayer, `initServer.sqf` for single player.

Needs in-game validation: `HandleDamage` blocking lethal hits (incl. vehicle
explosions and moving downed players out of vehicles), revive in hosted MP, respawn, player slots (empty in single player and with fewer than four players, joining later, body removed when a player leaves), seat/weapon gating, saved gear (new character, continued campaign, rejoin, respawn, removal of the old body), JIP actions, money RPCs, sending money (Money page, amount field, notification), civilian
agent `moveTo` behaviour and marker attachment, the dialogue window/subtitles,
the Campaign Hub and status bar layout and pictures, home terminals (dialog, gear swaps, kept and removed ammunition, attachments on the held weapon, vehicle spawning), gradual weather changes, savegame loading (`Loaded` handler, map handlers, task links, bleedout), start order (`init.sqf` unscheduled, before `steps.sqf`), layers spawned before the quest starts, kept people, steps.sqf restore and termination, kept quest objects (after the quest, a savegame and a mission start; simple objects), dynamic simulation on all groups, hunting enemies (start by sight and by shots, shooting between runs, search, giving up, return, `targetKnowledge` times), world layers (trigger copies, spawning, removal, taken vehicles, sleeping triggers, clearing before and after the quest starts, `simpleKillQuest` quests starting on entry and through a civilian's tip), quest tasks (logbook, marker moves, notifications, respawn), beds (sleep screen, time skip and weather sync, fog density), vehicle spawn points, notices, the briefing tutorial (pictures, page order, after a respawn), the quest banners (position, colours, sounds, order with the level-up sound, on top of windows and the map, on every player), merchant and teacher map markers (first talk, new mission start, joining later), the merchant, conversation, interaction, home purchase and sleep windows (layout, pictures, text on the right of list rows), air strikes (key after a savegame, jet flight and sound, blast sizes, kill credit, icon), supply drops (landing spot, parachute, crate content, vehicle menu, vehicles on slopes), no looting (inventory next to a body, a body's backpack, taking dropped weapons through the action menu, also after a hold action and a savegame), repairing vehicles (hold action, icon, distance, vehicles of other machines), searching bodies (hold action, dead units' side and weapon, unlocks), negotiator prices,
the newer civilian quests (town found on Stratis, clothes on agents, `blip1.wss` detector sound, escort following, seats and getting unstuck, attackers, car position beside the road, people wandering off afterwards),
`disableAI`/`allowDamage` on dialogue NPCs (incl. agents), talking animations, gestures and lips (agents, clients, smooth start and stop, stopping with the line, while turning, walking off afterwards), NPCs turning to the player and back (agents, grouped units, units with disabled simulation, seen from a client), `playSound3D` of
mission files, ambient dialogue and speeches (range, chat lines, voices stopping on death), `CfgRemoteExec` target 0 on a hosted server,
and the generated outpost, convoy and reinforcement quests (unit placement, statics and crews, convoy driving on its road loop,
reaction forces reaching the site, Mike-26 charge).

## Further reading

- `docs\systems-overview.md` - architecture and system behaviour.
- `docs\runtime-api.md` - function reference.
- `docs\quest-authoring.md` - how to author and package quests (Eden steps,
  manifest, layers/triggers, init and resume scripts).
