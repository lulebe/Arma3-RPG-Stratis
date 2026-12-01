# RPG Stratis

An Arma 3 mission scaffold for a continuous open-world RPG campaign. Quest
packages are authored in Eden, exported as SQF, and assembled into the main
mission with the dependency-free Windows PowerShell builder.

## Build a quest package

1. Copy `quest-template` into a uniquely named folder under `quests`.
2. Set the manifest `id` to the folder name and configure requirements,
   campaign progress, reward values, spawn sets, and Eden layer IDs or names.
3. In Eden, author AI-only quest assets in layers. Do not place Player/Playable
   units. Use a quest-prefixed variable name for each trigger, such as
   `RPG_quest_rescue_contact_area`.
4. Export the quest scenario with **Export as SQF**, replacing `quest.sqf`.
   Keep the entry trigger in a bootstrap layer, quest-area assets in deferred
   layers, and optional pickups in immediate or independently triggered layers.
5. From this mission folder, run `build.cmd`, then open the combined mission in
   Eden/Arma. Rebuild whenever a manifest or export changes.

The builder checks package structure, manifest fields, quest dependencies,
layer IDs, trigger names, reward values, cycles, and `selectPlayer`. It cannot
sandbox or prove the safety of downloaded SQF. Inspect and trust packages
before building. See [Quest Authoring](docs/quest-authoring.md) for the full
package/runtime contract and [Core Runtime API](docs/runtime-api.md) for
progression, economy, factions, UI, and medical APIs.

## Current runtime

The server owns quest state and rewards. The current foundation includes
versioned profile persistence, JIP state snapshots, quest start/complete/fail,
spawn-set tracking and failure cleanup, quest checkpoints/resume hooks, task and
journal records, faction reputation data, character XP/levels/skills/money, and
a first-pass Campaign Hub UI.

Stable per-character persistence requires a unique `RPG_characterId` or Eden
Variable Name on each playable unit. The current persistence is local to the
host/server profile, not a shared database. Most skill, faction, and world-state records are not yet connected to gameplay
effects; medical rank affects revive time.

Merchants, equipment/loadout flows, vehicle
ownership/skill enforcement, stamina effects, and complete
persistent-world entity behavior remain unimplemented. A vanilla-only damage,
downed/revive (including a First Aid Kit self-revive when no teammate is nearby),
and slow-regeneration baseline is present but untested in Arma.
Runtime validation is still required for UI config, save/restore, multiplayer,
JIP, medical locality/item behavior, and quest lifecycle behavior. See
[Systems Overview](docs/systems-overview.md) for implemented foundations,
design decisions, and the remaining work.

## Third-party code

- **L_ambiDrive** by [LAxemann](https://github.com/LAxemann/L_ambiDrive)
  provides the ambient civilian road traffic. It lives in the `L_ambiDrive`
  folder, is started from `initServer.sqf`, and is configured in
  `L_ambiDrive\config.sqf`. All credit for that script goes to its author; see
  the repository and `L_ambiDrive\readMe.txt` for its license and terms.
