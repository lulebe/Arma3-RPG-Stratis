# Snippet Reference

Every init line, variable, marker name, setting and function for building with this mission,
with a link to the details. Part 1 is for the main mission, part 2 for quests. Functions that are
not listed here are mostly internal.

**1. Core mission:** [Players](#players) · [Merchants and teachers](#merchants-and-teachers) ·
[Homes](#homes) · [Vehicles](#vehicles) · [World and AI](#world-and-ai) ·
[Ambient dialogue](#ambient-dialogue) · [Money, XP and reputation](#money-xp-and-reputation) · [Settings](#settings) ·
[Testing](#testing)

**2. Quests:** [Quest files](#quest-files) · [quest.json](#questjson) · [Layers](#layers) ·
[Offering and starting](#offering-and-starting) · [Status and progress](#status-and-progress) ·
[Tasks](#tasks) · [Dialogue](#dialogue) · [Interactions](#interactions)

Replace the example names and numbers. `this` works only in an Eden init field; in a script, use
the object's variable. Unless noted, functions run on the server, as all quest scripts and dialogue
code do.

# 1. Core mission

## Players

| Purpose | Snippet | Where | Details |
| --- | --- | --- | --- |
| Save a player slot's progress; each slot needs its own ID | `this setVariable ["RPG_characterId", "stratis_operator_5", true];` | Init field of the playable unit | [Character records](runtime-api.md#stable-character-records) |
| Multiplayer respawn points; a dead player returns at the closest one or at an owned home, if that is closer | `respawn_point_1`, `respawn_point_2`, ... | Marker name | [Persistence and joining](systems-overview.md#campaign-persistence-and-joining) |

## Merchants and teachers

These go in the NPC's init field. NPCs exported as agents belong in `agents.sqf`, see
[NPCs as agents](runtime-api.md#npcs-as-agents). One NPC can have several of these lines. For quest
givers, see [Offering and starting](#offering-and-starting). Each player buys unlocks and learns
skills only for themselves.

| Purpose | Snippet | Details |
| --- | --- | --- |
| Merchant | `[this, ["vehicle_civilian", "gear_rifle"], "Car Dealer"] call RPG_fnc_registerMerchant;` | [Merchants](runtime-api.md#merchant-npcs-and-equipment-unlocks) |
| Merchant with prices that follow civilian reputation (`false` for fixed prices) | `[this, ["gear_utility"], "Utility Shop", true] call RPG_fnc_registerMerchant;` | [Merchants](runtime-api.md#merchant-npcs-and-equipment-unlocks) |
| Skill teacher | `[this, ["driving", "medical"]] call RPG_fnc_registerSkillTeacher;` | [Skill teachers](runtime-api.md#skill-teacher-npcs) |
| Text of the map marker, instead of the shop name or "Teacher" | `[this, "Driving School"] call RPG_fnc_npcMarkerTitle;` | [Map markers](runtime-api.md#map-markers-of-merchants-and-teachers) |
| Personal introduction, said once, in the first conversation with any player | `[this, ["I'm always on the court.", "I could show you some stuff."]] call RPG_fnc_npcIntroduction;` | [Introductions](runtime-api.md#introductions-of-npcs) |
| Name shown in dialogue | `this setVariable ["RPG_dialogueName", "Carlo", true];` | [NPCs as agents](runtime-api.md#npcs-as-agents) |
| NPC in a fixed pose who must not turn to the player in dialogue | `this setVariable ["RPG_noDialogueTurn", true, true];` | [Dialogue](runtime-api.md#dialogue-system) |

**Merchant categories**

- Vehicles: `vehicle_civilian`, `vehicle_light`, `vehicle_armor`, `vehicle_air`,
  `vehicle_drone`
- Weapons: `gear_handgun`, `gear_smg`, `gear_rifle`, `gear_marksman`, `gear_sniper`,
  `gear_machinegun`, `gear_launcherdumb`, `gear_launcherlock`
- Equipment: `gear_attachments`, `gear_optics`, `gear_uniform`, `gear_vest`, `gear_headgear`,
  `gear_backpack`, `gear_utility`

**Skill IDs** ([effects](runtime-api.md#skill-effects)): `driving`, `piloting`, `drones`, `stamina`,
`strength`, `medical`, `weapons`, `explosives`,
`airStrike`, `supplyDrop`, `scavenger`, `negotiator`

## Homes

All parts of a home share its ID, here `home_a`.

| Purpose | Snippet | Where | Details |
| --- | --- | --- | --- |
| Purchasable home: ID, name, price | `[this, "home_a", "Marina Overwatch", 5000] call RPG_fnc_registerHome;` | Init field of a Game Logic | [Homes](runtime-api.md#homes) |
| Vehicle terminal | `[this, "home_a", "vehicles"] call RPG_fnc_registerHomeTerminal;` | Init field of any object | [Homes](runtime-api.md#homes) |
| Gear terminal | `[this, "home_a", "gear"] call RPG_fnc_registerHomeTerminal;` | Init field of any object | [Homes](runtime-api.md#homes) |
| Ammo terminal | `[this, "home_a", "ammo"] call RPG_fnc_registerHomeTerminal;` | Init field of any object | [Homes](runtime-api.md#homes) |
| Bed to skip time | `[this, "home_a", "bed"] call RPG_fnc_registerHomeTerminal;` | Init field of any object | [Beds](runtime-api.md#beds) |
| Spot and direction for vehicles from the terminal | `home_a_vehiclespawn` | Name of an "Empty" marker | [Homes](runtime-api.md#homes) |
| Give a home to the players for free | `["home_a"] call RPG_fnc_giveHome;` | `steps.sqf` or other server code | [Homes](runtime-api.md#homes) |

## Vehicles

| Purpose | Snippet | Where | Details |
| --- | --- | --- | --- |
| Spawn point that refills with a random vehicle from the list | `[this, ["C_Offroad_01_F", "C_Quadbike_01_F"]] call RPG_fnc_registerVehicleSpawn;` | Init field of a Game Logic | [Vehicle spawn points](runtime-api.md#vehicle-spawn-points) |

## World and AI

| Purpose | Snippet | Where | Details |
| --- | --- | --- | --- |
| Area without civilian or traffic spawns | `civ_block_1`, `civ_block_2`, ... | Name of a rectangle or ellipse marker | [Ambient civilians](systems-overview.md#ambient-civilians-and-interaction-markers) |
| Keep an AI group active far from players, also in quests | `this setVariable ["RPG_noDynamicSimulation", true];` | Init field of the group or one of its units | [Dynamic simulation](quest-authoring.md#dynamic-simulation) |
| Keep an enemy group at its post instead of hunting players, also in quests | `this setVariable ["RPG_noHunt", true];` | Init field of the group or one of its units | [Hunting enemies](quest-authoring.md#hunting-enemies) |

## Ambient dialogue

People who just talk, like a beggar in the street. Players nearby read the lines in the chat log and
hear the voice from the speaker, while they keep playing. This also works in quests, see
[Dialogue](#dialogue).

| Purpose | Snippet | Where | Details |
| --- | --- | --- | --- |
| Say random lines while players are near | `[this, ["Spare a coin?", "I had a boat once."]] call RPG_fnc_registerAmbientDialogue;` | Init field of the person or object | [Ambient dialogue](runtime-api.md#ambient-dialogue) |
| Same, with a voice file of 2.5 seconds for a line | `[this, [["Spare a coin?", "audio\coin.ogg", 2.5], "I had a boat once."]] call RPG_fnc_registerAmbientDialogue;` | Init field of the person or object | [Ambient dialogue](runtime-api.md#ambient-dialogue) |
| Same, heard within 40 m and with 5 to 10 seconds of silence between lines | `[this, ["Fresh fish!", "Cheap melons!"], 40, [5, 10]] call RPG_fnc_registerAmbientDialogue;` | Init field of the person or object | [Ambient dialogue](runtime-api.md#ambient-dialogue) |
| Give a speech once, all lines in order: heard within 60 m, starts when the first player is within 25 m | `[this, ["We are gathered here today.", "He was a good man."], 60, 25] call RPG_fnc_registerAmbientSpeech;` | Init field of the person or object | [Speeches](runtime-api.md#speeches) |
| Stop the random lines | `[_npc, []] call RPG_fnc_registerAmbientDialogue;` | Script or trigger | [Ambient dialogue](runtime-api.md#ambient-dialogue) |

## Money, XP and reputation

For triggers, dialogue and scripts, in the main mission or in quests. Quests already pay the rewards
from their `quest.json`.

| Purpose | Snippet | Details |
| --- | --- | --- |
| Get a player's character ID for the lines below | `private _id = [_player] call RPG_fnc_getCharacterId;` | [Character records](runtime-api.md#stable-character-records) |
| Give money | `[_id, 250] call RPG_fnc_addMoney;` | [Economy](runtime-api.md#progression-and-economy) |
| Take money; does nothing if the player has too little | `[_id, 75] call RPG_fnc_removeMoney;` | [Economy](runtime-api.md#progression-and-economy) |
| Move money between two online players | `[_fromId, _toId, 50] call RPG_fnc_transferMoney;` | [Economy](runtime-api.md#progression-and-economy) |
| Give XP | `[_id, 100] call RPG_fnc_awardExperience;` | [Economy](runtime-api.md#progression-and-economy) |
| Teach the next skill rank at its current price | `[_id, "medical"] call RPG_fnc_purchaseSkill;` | [Economy](runtime-api.md#progression-and-economy) |
| Set a reputation to a value from -100 to 100 (does not add) | `["civilians", 25] call RPG_fnc_setFactionReputation;` | [Factions](runtime-api.md#factions) |
| Open the Campaign Hub, on the player's machine | `[] call RPG_fnc_openRpgMenu;` | [Campaign Hub](runtime-api.md#campaign-hub) |

## Settings

These are in the files in [`rpg\config`](../rpg/config), except traffic. A comment above each
setting explains it.

| Purpose | Settings | File | Details |
| --- | --- | --- | --- |
| Goods and prices | `RPG_merchantCatalog`, `RPG_merchantCategoryDefinitions`, `RPG_civilianDiscountMax` | [`merchants.sqf`](../rpg/config/merchants.sqf) | [Merchants](runtime-api.md#merchant-npcs-and-equipment-unlocks) |
| Skill prices | `RPG_skillCostDefault`, `RPG_skillCosts` | [`teachers.sqf`](../rpg/config/teachers.sqf) | [Skill teachers](runtime-api.md#skill-teacher-npcs) |
| Greetings of merchants and teachers, and who has which voice | `RPG_greetingLines`, `RPG_greetingVoices`, `RPG_greetingVoiceCount` | [`general.sqf`](../rpg/config/general.sqf) | [Dialogue system](runtime-api.md#dialogue-system) |
| Look of the map markers of merchants and teachers | `RPG_npcMarkerType`, `RPG_npcMarkerColor` | [`general.sqf`](../rpg/config/general.sqf) | [Map markers](runtime-api.md#map-markers-of-merchants-and-teachers) |
| Skill needed for a mod weapon or small drone | `RPG_weaponSkillOverrides`, `RPG_smallDroneClasses` | [`skillEffects.sqf`](../rpg/config/skillEffects.sqf) | [Skill effects](runtime-api.md#skill-effects) |
| Vehicle repairs, air strikes, supply drops, searching bodies, better prices | `RPG_repair*`, `RPG_airStrike*`, `RPG_supplyDrop*`, `RPG_scavenger*`, `RPG_negotiator*` | [`skillEffects.sqf`](../rpg/config/skillEffects.sqf) | [Skill effects](runtime-api.md#skill-effects) |
| Time a notice, a quest banner or an objective banner stays on screen | `RPG_noticeSeconds`, `RPG_questBannerSeconds`, `RPG_objectiveBannerSeconds` | [`general.sqf`](../rpg/config/general.sqf) | [Notices](runtime-api.md#windows-status-bar-and-notices) |
| Levels | `RPG_xpPerLevel` | [`general.sqf`](../rpg/config/general.sqf) | [Character records](runtime-api.md#stable-character-records) |
| Damage, downed time, revive, healing | `RPG_*Damage*`, `RPG_downed*`, `RPG_revive*`, `RPG_healthRegen*` | [`medical.sqf`](../rpg/config/medical.sqf) | [Medical](runtime-api.md#vanilla-medical-baseline) |
| When enemies hunt players, how far and how long | `RPG_hunt*` | [`enemies.sqf`](../rpg/config/enemies.sqf) | [Hunting enemies](quest-authoring.md#hunting-enemies) |
| Ammo terminal | `RPG_ammoStock`, `RPG_ammoPrice*` | [`homes.sqf`](../rpg/config/homes.sqf) | [Homes](runtime-api.md#homes) |
| Beds | `RPG_sleep*` | [`homes.sqf`](../rpg/config/homes.sqf) | [Beds](runtime-api.md#beds) |
| Weather | `RPG_weather*` | [`weather.sqf`](../rpg/config/weather.sqf) | [Weather](systems-overview.md#weather) |
| Vehicle spawn points | `RPG_vehicle*` | [`general.sqf`](../rpg/config/general.sqf) | [Vehicle spawn points](systems-overview.md#vehicle-spawn-points) |
| Ambient civilians | `RPG_civilian*` | [`civilians.sqf`](../rpg/config/civilians.sqf) | [Ambient civilians](systems-overview.md#ambient-civilians-and-interaction-markers) |
| Civilian quests | `RPG_civilianQuest*` | [`civilians.sqf`](../rpg/config/civilians.sqf) | [Civilian quests](runtime-api.md#runtime-civilian-quests) |
| Time between the end of a quest and the removal of its layers | `RPG_questCleanupDelay` | [`general.sqf`](../rpg/config/general.sqf) | [Failure and cleanup](quest-authoring.md#failure-and-cleanup) |
| Distance at which world layers disappear | `RPG_worldDespawnMargin` | [`general.sqf`](../rpg/config/general.sqf) | [World layers](quest-authoring.md#world-layers) |
| Interaction distance and hold time | `RPG_interactDistance`, `RPG_interactHoldSeconds` | [`general.sqf`](../rpg/config/general.sqf) | [Interactions](runtime-api.md#interaction-system) |
| Dialogue speed and "Goodbye" text | `RPG_dialogue*` | [`general.sqf`](../rpg/config/general.sqf) | [Dialogue system](runtime-api.md#dialogue-system) |
| Animations and gestures while talking and the time between them | `RPG_talk*` | [`general.sqf`](../rpg/config/general.sqf) | [Dialogue system](runtime-api.md#dialogue-system) |
| Ambient dialogue distance and pauses | `RPG_ambientDialogue*` | [`general.sqf`](../rpg/config/general.sqf) | [Ambient dialogue](runtime-api.md#ambient-dialogue) |
| Road traffic | `L_ambiDrive_*` | [`L_ambiDrive\config.sqf`](../L_ambiDrive/config.sqf) | [Traffic](systems-overview.md#ambient-traffic-l_ambidrive) |

## Testing

| Purpose | Snippet | Where | Details |
| --- | --- | --- | --- |
| Let Claude run commands in the running game, until the mission ends | `call RPG_fnc_startCommandRunner` | Debug console of the host | [Command runner](runtime-api.md#command-runner) |

# 2. Quests

The [money, XP and reputation](#money-xp-and-reputation) functions, `RPG_noDynamicSimulation`
and `RPG_noHunt` ([World and AI](#world-and-ai)) work in quests too.

## Quest files

Each quest is a folder `quests\<questId>`. Run `build.cmd` after every change.

| File | Purpose | Starts with | Details |
| --- | --- | --- | --- |
| `quest.json` | Settings | | [Package layout](quest-authoring.md#package-layout) |
| `quest.sqf` | Eden export | | [Eden authoring](quest-authoring.md#eden-authoring) |
| `init.sqf` | Runs at every mission start, before `steps.sqf`; offers the quest | `params ["_questId"];` | [Init script](quest-authoring.md#init-script) |
| `steps.sqf` | Runs while the quest is active | `params ["_questId", "_doneTasks"];` | [Steps and loading](quest-authoring.md#steps-and-loading) |
| `resume.sqf` | Rarely needed: controls which layers return after a restart | `params ["_questId", "_checkpoint", "_savedSpawnSetIds"];` | [Resume script](quest-authoring.md#resume-script) |
| `audio\` | Voice files | | [Package layout](quest-authoring.md#package-layout) |

## quest.json

All of these are explained under [Package layout](quest-authoring.md#package-layout), and
`completeOnClear` under [World layers](quest-authoring.md#world-layers).

| Setting | Required | Purpose |
| --- | --- | --- |
| `"id": "rescue_contact"` | yes | Same as the folder name; lowercase |
| `"name": "Rescue the Contact"` | yes | Name shown to players |
| `"requires": ["other_quest"]` | yes | Quests to complete first; `[]` for none |
| `"minProgress": 0` | yes | Campaign progress needed |
| `"progressReward": 1` | yes | Campaign progress gained |
| `"xpReward": 100` | no | XP for every online player |
| `"moneyReward": 250` | no | Money for every online player |
| `"briefing": "Find the contact."` | no | Text of the offer, up to 120 characters |
| `"allowCancel": true` | no | Shows a cancel button in the Campaign Hub |
| `"completeOnClear": true` | no | Starts the quest when players enter the area of a world layer, and completes it when all its world layers are cleared |
| `"spawnSets": [ ... ]` | no | When each Eden layer spawns; without it, everything spawns at the start |

## Layers

Entries for `spawnSets` in `quest.json`:

| The layer spawns | Entry | Details |
| --- | --- | --- |
| When the quest starts | `{ "id": "bootstrap", "layer": "bootstrap", "trigger": "" }` | [Spawning layers](quest-authoring.md#spawning-layers) |
| When an Eden trigger activates | `{ "id": "main", "layer": "main", "trigger": "RPG_quest_rescue_contact_area" }` | [Spawning layers](quest-authoring.md#spawning-layers) |
| When a script asks for it | `{ "id": "reinforcements", "layer": "reinforcements", "trigger": "manual" }` | [Spawning layers](quest-authoring.md#spawning-layers) |
| Through its trigger, also without the quest | `{ "id": "main", "layer": "main", "trigger": "RPG_quest_rescue_contact_area", "world": true }` | [World layers](quest-authoring.md#world-layers) |

Trigger variable names in Eden must follow `RPG_quest_<questId>_<suffix>`
([Eden authoring](quest-authoring.md#eden-authoring)).

Layers in scripts:

| Purpose | Snippet | Details |
| --- | --- | --- |
| Spawn a layer | `[_questId, "reinforcements"] call RPG_fnc_spawnQuestSet;` | [Spawning layers](quest-authoring.md#spawning-layers) |
| Spawn a layer before the quest starts | the same line in `init.sqf` | [Before the quest starts](quest-authoring.md#before-the-quest-starts) |
| Wait until a layer exists | `[_questId, "main"] call RPG_fnc_waitForQuestSet;` | [Spawning layers](quest-authoring.md#spawning-layers) |
| Wait until all enemies of a layer are dead | `waitUntil {sleep 2; [_questId, "main"] call RPG_fnc_isQuestSetCleared};` | [World layers](quest-authoring.md#world-layers) |
| Wait until a player is in a trigger area | `waitUntil {sleep 1; (allPlayers findIf {_x inArea RPG_quest_rescue_contact_area}) >= 0};` | [World layers](quest-authoring.md#world-layers) |
| Keep an object, vehicle or person in the world when the layer disappears | `this setVariable ["RPG_keepAfterQuest", true];` in its init field | [Kept objects](quest-authoring.md#kept-objects) |
| Delete the quest's layers early, except world layers and kept objects | `[_questId] call RPG_fnc_cleanupQuest;` | [Failure and cleanup](quest-authoring.md#failure-and-cleanup) |

## Offering and starting

Use these in `init.sqf`, or with `this` in the init field of an NPC or object.

| Purpose | Snippet | Details |
| --- | --- | --- |
| Offer one or more quests | `[_npc, ["rescue_contact"]] call RPG_fnc_registerQuestGiver;` | [Quest offers](runtime-api.md#quest-offers) |
| Same, without the option to decline | `[_npc, ["rescue_contact"], false] call RPG_fnc_registerQuestGiver;` | [Quest offers](runtime-api.md#quest-offers) |
| Offer with your own menu text, only in `init.sqf` (add `false` for no decline) | `[_npc, _questId, "Ask about the courier"] call RPG_fnc_addQuestOfferTopic;` | [Quest offers](runtime-api.md#quest-offers) |
| Take an offer back | `[_npc, "quest:rescue_contact"] call RPG_fnc_removeDialogueTopic;` | [Quest offers](runtime-api.md#quest-offers) |
| Start without an offer, for example from a trigger | `if (isServer) then {["rescue_contact", "active"] call RPG_fnc_setQuestStatus};` | [Runtime API](quest-authoring.md#runtime-api) |
| Wait for another quest; in `init.sqf` only inside a `spawn` | `waitUntil {sleep 5; (["other_quest"] call RPG_fnc_getQuestStatus) isEqualTo "completed"};` | [Init script](quest-authoring.md#init-script) |

## Status and progress

| Purpose | Snippet | Details |
| --- | --- | --- |
| Complete with rewards | `[_questId, "completed"] call RPG_fnc_setQuestStatus;` | [Quest status](quest-authoring.md#quest-status) |
| Fail | `[_questId, "failed"] call RPG_fnc_setQuestStatus;` | [Quest status](quest-authoring.md#quest-status) |
| End without rewards or failure | `[_questId, "canceled"] call RPG_fnc_setQuestStatus;` | [Quest status](quest-authoring.md#quest-status) |
| Read the status | `[_questId] call RPG_fnc_getQuestStatus` | [Quest status](quest-authoring.md#quest-status) |
| Remember a choice or stage | `[_questId, "contact_rescued", [true, 2]] call RPG_fnc_setQuestCheckpoint;` | [Runtime API](quest-authoring.md#runtime-api) |
| Read it again | `RPG_questCheckpoints getOrDefault [_questId, ["", []]]` | [Steps and loading](quest-authoring.md#steps-and-loading) |

Statuses: `available`, `active`, `completed`, `failed`, `canceled`. The last three are final.

## Tasks

| Purpose | Snippet | Details |
| --- | --- | --- |
| Add a task: ID, title, text, place, icon | `[_questId, "find", "Find the contact", "Search the village.", "village_marker", "search"] call RPG_fnc_addQuestTask;` | [Tasks](quest-authoring.md#tasks) |
| Move its marker, optionally with new text | `[_questId, "find", _newPosition, "They moved to the harbor."] call RPG_fnc_updateQuestTask;` | [Tasks](quest-authoring.md#tasks) |
| Finish it (or `"failed"`, `"canceled"`) | `[_questId, "find", "succeeded"] call RPG_fnc_setQuestTaskState;` | [Tasks](quest-authoring.md#tasks) |
| Read its state | `[_questId, "find"] call RPG_fnc_getQuestTaskState` | [Tasks](quest-authoring.md#tasks) |
| Wait until it is finished | `[_questId, "find"] call RPG_fnc_waitForQuestTask;` | [Steps and loading](quest-authoring.md#steps-and-loading) |
| Delete it without a notification | `[_questId, "find"] call RPG_fnc_removeQuestTask;` | [Tasks](quest-authoring.md#tasks) |

## Dialogue

A conversation is a list of nodes: `[id, lines, answers, code]`. An answer is `[label, next node]`,
`""` ends the talk and `"__menu"` goes back to the NPC's topic menu.

```sqf
[_npc, _questId, "talk", "Are you the contact?", [
    ["start", "Who sent you?", [["The resistance.", "friend"], ["Goodbye.", ""]]],
    ["friend", "Finally. Let's go.", [], { /* code after the talk */ }]
]] call RPG_fnc_addQuestDialogueTopic;
```

| Purpose | Snippet | Details |
| --- | --- | --- |
| Quest conversation | See above | [Quest dialogue](quest-authoring.md#quest-dialogue) |
| Remove it | `[_npc, _questId, "talk"] call RPG_fnc_removeQuestDialogueTopic;` | [Quest dialogue](quest-authoring.md#quest-dialogue) |
| Conversation that belongs to no quest; takes nodes or code | `[_npc, "greet", "Who are you?", [["start", "Just a local."]]] call RPG_fnc_addDialogueTopic;` | [Dialogue system](runtime-api.md#dialogue-system) |
| Remove it | `[_npc, "greet"] call RPG_fnc_removeDialogueTopic;` | [Dialogue system](runtime-api.md#dialogue-system) |
| Say one line, also outside a conversation | `[_npc, "Not yet!"] call RPG_fnc_dialogueSay;` | [Dialogue system](runtime-api.md#dialogue-system) |
| Say a line with a voice file of 3.5 seconds | `[_npc, "Hello.", [_questId, "hello.ogg"] call RPG_fnc_questAudio, 3.5] call RPG_fnc_dialogueSay;` | [Dialogue system](runtime-api.md#dialogue-system) |
| Say one line in passing: only nearby players get it, in the chat log | `[_npc, "Did you hear that?"] call RPG_fnc_ambientSay;` | [Ambient dialogue](runtime-api.md#ambient-dialogue) |
| Say random lines in passing again and again | `[_npc, ["Did you hear that?", "I want to go home."]] call RPG_fnc_registerAmbientDialogue;` | [Ambient dialogue](runtime-api.md#ambient-dialogue) |
| Give a speech once when players get close (heard within 60 m, starts within 25 m) | `[_npc, ["We are gathered here today.", "He was a good man."], 60, 25] call RPG_fnc_registerAmbientSpeech;` | [Speeches](runtime-api.md#speeches) |
| Wait in `steps.sqf` until the speech is over | `[_npc] call RPG_fnc_waitForAmbientSpeech;` | [Speeches](runtime-api.md#speeches) |
| Ask for an answer in topic code; returns its ID | `private _answer = [_player, [["yes", "Yes."], ["no", "No."]], "Ready?"] call RPG_fnc_dialogueAsk;` | [Dialogue system](runtime-api.md#dialogue-system) |
| "Goodbye" entry for such an answer list | `[] call RPG_fnc_dialogueEndOption` | [Dialogue system](runtime-api.md#dialogue-system) |
| Close the conversation from code | `[_player] call RPG_fnc_endDialogue;` | [Dialogue system](runtime-api.md#dialogue-system) |
| Open an object's topic menu from code | `[_source, _player] call RPG_fnc_startDialogue;` | [Init script](quest-authoring.md#init-script) |
| Skill lesson in your own topic code | `[_npc, _player, ["driving"]] call RPG_fnc_dialogueSkillTraining;` | [Skill training](runtime-api.md#skill-training) |

## Interactions

| Purpose | Snippet | Details |
| --- | --- | --- |
| Hold action on any object | `[_note, "read", "Read note", {params ["_object", "_player", "_args"]; /* code */}, [_questId]] call RPG_fnc_addInteractionOption;` | [Interactions](runtime-api.md#interaction-system) |
| Same, with a shorter distance (2 m, at most 3) and its own hold time (1.5 s) | `[_note, "read", "Read note", { /* code */ }, [_questId], 2, 1.5] call RPG_fnc_addInteractionOption;` | [Interactions](runtime-api.md#interaction-system) |
| Remove it | `[_note, "read"] call RPG_fnc_removeInteractionOption;` | [Interactions](runtime-api.md#interaction-system) |
| Title for an object with several options; set it before adding them | `_note setVariable ["RPG_interactionTitle", "Search", true];` | [Beds](runtime-api.md#beds) |
