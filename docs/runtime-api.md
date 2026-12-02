# Core Runtime API

The functions below are server-side primitives unless stated otherwise. Quest
code should call them on the server; do not let clients write the backing
hashmaps directly. Skill training is requested from configured teacher NPCs and
validated on the server. Money-transfer UI is not implemented.

## Stable character records

Set a stable `RPG_characterId` on each playable unit, or give the unit a stable
Eden Variable Name. The ID is lowercased and follows the character slot across
respawns. If no stable ID exists, character progression will not persist.
The current playable Stratis operator uses `stratis_operator_1`; assign a
different stable ID to every additional playable slot.

Character records are named hashmaps in server/client runtime state. The named
fields are `xp`, `level`, `skillPoints`, `money`, and `skills`
(`[[skillId, rank], ...]`). Persistence converts these records to named
field-pair arrays; runtime code should use `RPG_fnc_characterRecordGet`,
`RPG_fnc_characterRecordSet`, and `RPG_fnc_characterRecordNew` rather than
positional indexes.

Level thresholds use
`RPG_xpPerLevel` multiplied by the current level; each level gained awards one
skill point, up to `RPG_maxCharacterLevel`.

## Progression and economy

```sqf
["character_id", 100, "quest:rescue_contact:xp:character_id"]
    call RPG_fnc_awardExperience;

["character_id", 250, "quest:rescue_contact:money:character_id"]
    call RPG_fnc_addMoney;

[75, "shop:repair-kit:transaction-001"] call RPG_fnc_removeMoney;

["sender_id", "recipient_id", 50, "transfer:unique-request-id"]
    call RPG_fnc_transferMoney;

["character_id", "medical"] call RPG_fnc_purchaseSkill;
```

XP and money amounts must be whole numbers. `RPG_fnc_addMoney` and
`RPG_fnc_removeMoney` accept positive amounts and require a unique transaction
ID. On the server, call them as `[characterId, amount, transactionId]`. On a
client, call them as `[amount, transactionId]`; the server resolves the caller's
character from its network owner, applies the change, publishes the updated
snapshot, and queues persistence. The client receives an asynchronous result.
Repeated transaction IDs are rejected, and removals cannot reduce a balance
below zero. Client-provided amounts are trusted in this co-op mission; quest
rewards should still be granted by server-side quest logic. Transfers require both
characters to be online, within 5 metres, and have enough funds. Skill purchase
uses the per-rank skill-point and money cost (`RPG_skillCosts` / `RPG_skillCostDefault`),
maximum rank, and prerequisites in
`rpg\config.sqf`. Teacher interactions resolve the character from the requesting
player's network owner rather than trusting a client-supplied character ID.
Skill purchases do not yet have a dedicated transaction ID.

The current medical skill has three ranks at one skill point per rank. It
shortens revive duration; rank 0 takes 10 seconds, rank 1 takes 5 seconds,
rank 2 takes 2.5 seconds, and rank 3 is limited to 2 seconds.

## Skill effects

- **Driving / Pilot:** rank 1 permits the driver/pilot seat; rank 2 permits
  turret, gunner, and commander seats. Rank 3 in either skill grants the Arma
  engineer trait for vehicle repair. Aircraft use Pilot; land vehicles and
  ships use Driving. Arma reports seat entry after it occurs, so an unauthorized
  player is immediately moved back out.
- **Endurance:** each rank reduces fatigue gained while exerting yourself by
  10%. **Strength** adds 5% per rank, requires at least one Endurance rank, and
  combines with Endurance up to a 75% reduction. These values are tunable in
  `rpg\config.sqf`.
- **Rifles, Machine Gunner, Marksman, Heavy Weapons, Demolitions:** gate
  standard rifles, machine guns, sniper rifles, launchers, and explosive
  equipment/throwables respectively. A restricted weapon stays in inventory
  but is switched away from; unauthorized shots are suppressed.

Weapon classes are categorized from their `CfgWeapons` type and common class
name prefixes (`srifle`, `lmg`, `mmg`, `mgun`). Add nonstandard or mod weapon
classes to `RPG_weaponSkillOverrides` in `rpg\config.sqf`, for example:

```sqf
RPG_weaponSkillOverrides = createHashMapFromArray [
    ["myMod_customLMG", "machineGuns"]
];
```

### Skill teacher NPCs

Register a placed or server-spawned NPC with the skills it teaches:

```sqf
[this, ["driving", "stamina"]] call RPG_fnc_registerSkillTeacher;
```

Registration is explicit; ordinary NPCs do not become teachers automatically.
Put the call in the teacher's Eden init field, or call it from server code
after spawning the unit. It adds a "I want to learn a skill." dialogue topic that
runs the standard skill-learning path (see Dialogue system > Skill training).
Pass an empty list to remove the topic:

```sqf
[_teacher, []] call RPG_fnc_registerSkillTeacher;
```

Prices are set in `rpg\config.sqf`: `RPG_skillCostDefault = [skillPoints, money]`
(default `[1, 100]`) applies to every skill rank, and `RPG_skillCosts` lists
overrides as `[skillId, rank, skillPoints, money]`, e.g. `["driving", 2, 1, 250]`.
Skill display names are in `RPG_skillNames`. Skill definitions are
`[skillId, maxRank, prerequisiteSkillIds]`.

## Interaction system

Players interact with NPCs and objects with one key: the **Use Action 1**
slot in Options > Controls > Custom Controls (configurable through
`RPG_interactAction` in `rpg\config.sqf`). No default key is bound; the HUD
prompt tells the player to bind it. Within `RPG_interactDistance` (3 m) of an
object that has options, a prompt above the HUD shows `[KEY] <label>`; with
several options the key opens a small list menu.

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

Options are not saved; add them again from the quest's `init.sqf` at every
mission start. The server revalidates the caller, distance, and that the option
exists before running the handler. Any object can be interactable; pair it with
`[_object] call RPG_fnc_createQuestMarker` only for a manually marked source
outside the quest-offer topic system. For conversations use dialogue topics
(below) rather than raw options.

## Dialogue system

Conversations are built from **topics**. An NPC with at least one topic gets a
"Talk" interaction; talking always opens a menu of the NPC's currently
available topics (plus "Goodbye"), so several quests, a skill teacher and an
explicit quest offer can share one NPC. Picking a topic runs its handler, a scheduled
server script that drives the conversation line by line. When the handler
returns, the player is back at the topic menu.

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
managing a quest marker yourself. It makes the same topic available through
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

Use this for quest offers, in-progress updates and final report/completion
dialogue. Quest code adds the topic only at the appropriate stage and removes it
afterward. When any attached offer or quest-dialogue topic is registered, the object gets a
single sphere. The offer helper uses `addQuestOfferTopic` because it additionally
starts a quest through accept/decline.

- **`RPG_fnc_dialogueSay [_speaker, _text, _sound, _duration]`**: one line, shown to
  every player (the speaker's line also appears in the conversation window). A
  voice file, if given, plays for everyone nearby. The script waits `_duration`
  seconds (`-1` derives it from the text length via `RPG_dialogueMinSeconds` and
  `RPG_dialogueSecondsPerCharacter`; set it to the voice file's length when
  using audio) so lines auto-advance. Called **outside** a conversation (any
  server code, even unscheduled, e.g. from an interaction handler or trigger) it
  is a plain subtitle with no window, no lock: the "not yet, finish the task
  first" case. The speaker can also be a player.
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
  Put audio (`.ogg`, `.wav`, `.wss`) in `quests\<id>\audio\`; the build copies it
  to `rpg\generated\audio\<id>\`. The build wipes and recreates that folder.

Who sees what: the player who used "Talk" gets the dialogue window and makes
the choices. Every other player sees speaker lines and the chosen answers as
subtitles above the HUD and hears the voice lines. Only one conversation per
NPC and per player at a time ("They are busy talking right now").

Protection: while a conversation runs, the player and the NPC are invincible
and captive (AI ignores them) and the NPC cannot move and faces the player;
the previous damage/captive state is restored on every way out (end, Esc,
goodbye). The player is also held in place (position and velocity locked while
on foot), so the conversation cannot be walked away from. The only watchdog ends
a conversation if the NPC is deleted/dies or the player disconnects/dies.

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

### Skill training

`[_npc, _player, _skillIds] call RPG_fnc_dialogueSkillTraining` is the standard
learn-a-skill path (what `registerSkillTeacher` uses). It lists only the next
rank of each skill the player can learn now (prerequisites met), with skill-point
and money prices; entries the player cannot afford are greyed with a tooltip.
Choosing one trains it, closes the dialogue and shows a "Skill learned" notification.
Call it from your own topic handler to build a custom teacher.

### Quest offers

`addQuestOfferTopic [_source, _questId, _label, _allowDecline]` explicitly attaches one
quest to an NPC, document, vehicle or other object. `_allowDecline` defaults to
`true`; pass `false` for an accept-only story offer. Quest code adds and removes the topic to control exactly when
the offer is present. `registerQuestGiver`
is only a convenience wrapper for several explicit IDs and an optional allow-decline
flag:
`[_source, ["quest_a", "quest_b"], false] call RPG_fnc_registerQuestGiver`. It does not
discover available quests or offer every quest to every source.

The topic handler `RPG_fnc_dialogueQuestOffer [_source, _player, _questId, _allowDecline]` says the
manifest `briefing`, asks accept/decline, starts the quest and closes the dialogue
on success. The floating quest sphere is automatic: it appears whenever at least
one explicit quest-offer or quest-dialogue topic registered on that object and
is removed when no quest-specific dialogue remains registered. Quest
authors do not call `createQuestMarker` or `removeQuestMarker` for quest topics.
Passing `_allowDecline` as `false` shows only the accept choice. A declined
offer calls `RPG_fnc_cancelQuestOffer`, persists `"canceled"`, removes the
offer topic, and closes the dialogue without failure UI. Because cancellation
happens before `RPG_fnc_startQuest`, no Eden assets exist to clean.

## Factions

```sqf
["stratis_resistance", 25] call RPG_fnc_setFactionReputation;
```

Reputation is campaign-wide and clamped to `-100..100`. This currently records
and synchronizes a value only; it does not yet alter hostility, prices, patrols,
or dialogue.

## Quest, task, and journal functions

See [Quest Authoring](quest-authoring.md) for quest lifecycle, checkpoints,
spawn sets, failure/completion cleanup, resume scripts, and task/journal signatures.

## Campaign Hub

Players can open the first-pass UI from the local action menu, or mission code
can open it with:

```sqf
[] call RPG_fnc_openRpgMenu;
```

The hub displays synchronized quest/task, character, faction, and journal data,
including skill ranks, but no longer spends skill points. It does not yet
provide money transfer, merchant, inventory, loadout, or dialogue workflows.

## Vanilla medical baseline

The medical values in `rpg\config.sqf` are:

- Non-explosive/bullet damage multiplier: `0.25`, with each per-hitpoint
  increment capped at `0.25`.
- Explosive damage multiplier: `0.1`, with each explosive hitpoint-damage
  increment capped at `0.2`.
- Downed threshold: `0.9`; the damage increment that would cross the threshold
  is rejected, and further damage is ignored while downed.
- Downed duration: `120` seconds.
- Revive distance: `3` metres.
- Revive item: one consumed vanilla `FirstAidKit`; player units receive one
  during medical initialization if they do not already carry one.
- Base revive duration: `10` seconds, modified by medical skill, with a
  `2`-second minimum.
- Health regeneration: after `60` seconds without damage, reduce damage by
  `0.01` every `20` seconds.

The handler classifies projectiles through `CfgAmmo`'s `explosive`,
`indirectHit`, and `indirectHitRange` values. Unrecognized or non-explosive
projectiles use the non-explosive multiplier. When a hit would cross the downed
threshold, it is blocked before the engine applies lethal damage, so the player
remains alive for the revive flow.

If no capable teammate is within revive range, the downed player can self-revive
with their own First Aid Kit. The action and inventory commands, damage
locality, and unconscious-state transitions have not been tested in an Arma
multiplayer runtime.
