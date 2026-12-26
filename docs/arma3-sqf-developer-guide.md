# Arma 3 Mission Scripting: Developer Guide for AI Assistants

Working reference for writing, reviewing and debugging SQF in a custom Arma 3 mission. It is based on the Bohemia Interactive Community wiki (BIKI) and written to be loaded into an AI assistant's context.

**Trust labels.** Every section carries one of these:

- **[WIKI]**: taken from a BIKI page read while writing this guide (list in section 20).
- **[UNVERIFIED]**: general SQF knowledge that was not checked against the wiki. Usually right, but confirm exact signatures before relying on them.

All code samples are original. They have not been run in the game.

---

## 0. Mission facts (fill in first)

An AI should ask for any of these that are blank and matter to the task.

| Fact | Value |
|---|---|
| Function/variable tag (3-5 letters) | `MIS` is used as the placeholder in this guide |
| Terrain | |
| Mode (singleplayer, co-op, PvP) and max players | |
| Host type (player-hosted, dedicated, headless clients) | |
| Join in progress allowed? | |
| Required mods (CBA_A3, ACE3, others) | CBA_A3 and Enhanced Movement. For editing only, 3den Enhanced and Eden Agency are recommended |
| Respawn type | |
| Persistence between sessions? | |
| Minimum game version | |

---

## 1. Rules for the AI

1. **Never invent a command or function.** If unsure, look it up at `https://community.bistudio.com/wiki/<name>` (for example `/wiki/remoteExec`, `/wiki/BIS_fnc_taskCreate`). If you can't look it up, say so.
2. **State where each script runs**: server, every client, one client, or wherever an object is local.
3. **Check locality for every command** that changes the world. Its wiki page has icons for argument and effect locality.
4. **State whether code is scheduled or unscheduled.** No `sleep`, `uiSleep` or waiting `waitUntil` in unscheduled code.
5. **Design for join in progress (JIP).** Ask what a player who joins 20 minutes late will see.
6. **The server decides.** Clients request, the server validates and changes state, and results go out to clients.
7. **Declare every local** with `private` or `params`. Prefix every global with the tag.
8. **Put logic in CfgFunctions functions**, not in object init fields or repeated `execVM`.
9. **Guard against null and nil**: `isNull` for objects and groups, `isNil "name"` for variables, defaults in `getVariable` and `params`.
10. **Give every loop an exit condition and a delay.**
11. **Do not add mod dependencies** (CBA, ACE) unless section 0 lists them.
12. **SQF is not C, JavaScript or Python.** There is no `return`, no `+=`, no `i++`, no ternary `?:`, and no `else if`.

**When delivering code, include:** the file path, where it runs, how it is called, any `description.ext` entries it needs, and how to test it.

---

## 2. Project layout

[UNVERIFIED]

```text
MyMission.Altis/
  mission.sqm            Eden Editor data; do not edit by hand
  description.ext        Mission config
  initServer.sqf         Server start-up
  initPlayerLocal.sqf    Per-player start-up on that player's machine
  onPlayerKilled.sqf
  onPlayerRespawn.sqf
  stringtable.xml        Translations
  config/
    CfgFunctions.hpp
    CfgRemoteExec.hpp
  functions/
    core/fn_setPhase.sqf
    supply/fn_requestSupplies.sqf
  sounds/  images/  ui/
```

- The folder suffix after the dot is the terrain's class name.
- `description.ext` can pull in files with `#include "config\CfgFunctions.hpp"`.
- After changing `description.ext`, save or reload the mission in the editor so the preview picks it up. [WIKI]

---

## 3. SQF language

### 3.1 Syntax

[UNVERIFIED]

- Statements end with `;`. A block `{ ... }` is a value of type Code, so it also needs `;` after it when it ends a statement.
- A code block returns its last evaluated expression. Convention is to leave the `;` off that last line.
- Commands come in three shapes: nular (`player`), unary (`alive _unit`), binary (`_unit setDamage 1`).
- Commands and variable names are case-insensitive.
- Comments are `//` and `/* */`. The preprocessor strips them, so code compiled from a raw string must not contain them.
- Strings use `"..."` or `'...'`. Double a quote to escape it: `"say ""hi"""`.
- Preprocessor: `#include`, `#define`, `#ifdef`, `#ifndef`, `#else`, `#endif`.

### 3.2 Operator precedence (highest first)

[UNVERIFIED]

| Level | Operators |
|---|---|
| 11 | Nular commands, variables, literals, anything in brackets |
| 10 | Unary commands, unary `+` and `-`, `!`, `not` |
| 9 | `#` (array index) |
| 8 | `^` |
| 7 | `*` `/` `%` `mod` `atan2` |
| 6 | `+` `-` `min` `max` |
| 5 | `else` |
| 4 | All other binary commands (`select`, `distance`, `setPos`, ...) |
| 3 | `==` `!=` `<` `>` `<=` `>=` `>>` |
| 2 | `&&` `and` |
| 1 | `\|\|` `or` |

| Written | Parsed as |
|---|---|
| `count _arr - 1` | `(count _arr) - 1` |
| `_arr select _i + 1` | `_arr select (_i + 1)` |
| `_arr select 0 == 5` | `(_arr select 0) == 5` |
| `_a distance _b < 50` | `(_a distance _b) < 50` |
| `_x getVariable "n" + 1` | `_x getVariable ("n" + 1)`, which is an error |

When in doubt, add parentheses.

### 3.3 Data types

[UNVERIFIED]

| Type | Null or empty value | Notes |
|---|---|---|
| Number | none | 32-bit float. Integers are exact only up to 16,777,216 |
| String | `""` | `==` ignores case, `isEqualTo` respects it |
| Boolean | none | Compare with `isEqualTo` |
| Array | `[]` | Zero-based, passed by reference |
| HashMap | `createHashMap` | Passed by reference |
| Code | `{}` | First-class value |
| Object | `objNull` | Units, vehicles, buildings, triggers |
| Group | `grpNull` | |
| Side | `sideUnknown` | `west`, `east`, `independent`, `civilian` |
| Config | `configNull` | Navigate with `>>` |
| Display / Control | `displayNull` / `controlNull` | Can't be saved; see section 14 |
| Script handle | `scriptNull` | Returned by `spawn` and `execVM` |
| Nothing | `nil` | Undefined |

### 3.4 Variables and scope

[WIKI]

- Local names start with an underscore; global names must not.
- A local lives in the block that defines it. To use a value after an `if` or loop, declare it before that block.
- A global is visible across one machine, not across the network. Broadcasting takes `publicVariable`, and every later change must be broadcast again.
- Editor object names are globals. Don't reassign them.
- Reading an undefined variable raises an error. Assigning `nil` deletes a variable.
- Functions kept in ordinary globals can be overwritten by attackers. Use `compileFinal` or CfgFunctions.

[UNVERIFIED]

- Child scopes (`if`, loops, `call`) can read and overwrite the parent's locals. `private` prevents accidental overwrites.
- `spawn`, `execVM`, event handlers and action code do **not** inherit locals. Pass data as arguments.
- Namespaces: `missionNamespace` (default), `uiNamespace`, `profileNamespace` (persistent), `missionProfileNamespace` (persistent per mission), `parsingNamespace`.

```sqf
private _phase = missionNamespace getVariable ["MIS_phase", "SETUP"];
missionNamespace setVariable ["MIS_phase", "ASSAULT", true]; // true = broadcast

private _message = "Wait";
if (_phase == "SETUP") then {
    _message = "Get ready"; // changes the outer variable
};
```

### 3.5 Automatic ("magic") variables

[WIKI]

| Variable | Where | Holds |
|---|---|---|
| `_this` | Called or spawned code | The arguments |
| `_x` | `forEach`, `count` with a condition | Current element (HashMap: the key) |
| `_y` | `forEach` over a HashMap | Current value |
| `_forEachIndex` | `forEach` | Current index |
| `_exception` | `catch` block | Thrown value |
| `thisList`, `thisTrigger` | Trigger activation and deactivation | Detected objects, the trigger |

[UNVERIFIED] `_x` is also set in `apply`, `select {}` and `findIf`. Event handler code gets `_thisEventHandler`; mission event handlers also get `_thisArgs`. `this` exists in object init fields.

### 3.6 Function parameters

[UNVERIFIED]

`params` entries are `"_name"` or `["_name", default, [allowed types], allowedArraySizes]`.

```sqf
params [
    ["_unit", objNull, [objNull]],
    ["_radius", 100, [0]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];
if (isNull _unit) exitWith { false };
```

### 3.7 Control flow

[UNVERIFIED]

```sqf
if (_a > 5) then { hint "high" } else { hint "low" };

// Multi-way branch: there is no "else if"
switch (true) do {
    case (_a > 10): { hint "big" };
    case (_a > 5): { hint "medium" };
    default { hint "small" }; // no colon after default
};

for "_i" from 0 to 9 do { systemChat str _i }; // 0 to 9 inclusive

{ _x setDamage 0 } forEach units group player;

while { alive player } do { sleep 1 };

waitUntil { sleep 0.5; !alive player }; // must end in a Boolean

private _label = ["dead", "alive"] select (alive player); // false -> 0, true -> 1

try { throw "bad input" } catch { diag_log _exception };
```

- `exitWith` leaves the **current scope only**. Inside a loop body it ends the loop, not the function.
- `break` and `continue` exist in current versions.
- To leave a function early, put `if (...) exitWith { ... };` at the function's top level.

### 3.8 Arrays

[UNVERIFIED] unless a performance note says otherwise.

| Task | Use |
|---|---|
| Read | `_a select 0`, `_a # 0`, `_a param [0, default]` (safe) |
| Add | `pushBack`, `pushBackUnique`, `append`, `insert` |
| Remove | `deleteAt`, `deleteRange` |
| Filter / map | `_a select { _x > 1 }`, `_a apply { _x * 2 }` |
| Search | `in`, `find`, `findIf` (returns -1 if none) |
| Order | `_a sort true` (in place, ascending), `reverse _a` |
| Combine | `+` (new array), `arrayIntersect`, `flatten` |
| Random | `selectRandom`, `selectRandomWeighted` |
| Copy | `+_a` (deep copy). `_b = _a` only copies the reference |

Don't delete elements while looping forward over the same array. Filter with `select` instead.

### 3.9 HashMaps

[WIKI]

- Assigning a HashMap copies the reference, so edits show up everywhere it is held. Use `+_map` for a deep copy.
- `forEach` gives `_x` as key and `_y` as value, in no guaranteed order.
- Keys must be hashable constants. Objects can't be keys directly; use `hashValue _object`.
- Large numeric keys can collide because of float rounding. Use strings for IDs.
- Prefer arrays for ordered data and iteration, HashMaps for lookup by key.

[UNVERIFIED] command forms:

```sqf
private _stock = createHashMapFromArray [["ammo", 10], ["medical", 4]];
_stock set ["fuel", 2];
private _ammo = _stock getOrDefault ["ammo", 0];
if ("fuel" in _stock) then { _stock deleteAt "fuel" };
{ diag_log format ["%1 = %2", _x, _y] } forEach _stock;
```

String keys are case-sensitive. A HashMap sent over the network arrives as a separate copy.

### 3.10 Strings

[UNVERIFIED]

- `format ["%1 has %2", name _unit, _count]`; placeholders start at `%1`.
- `["a", "b"] joinString ", "`, `"a,b" splitString ","`, `str _value`, `parseNumber "42"`, `toUpperANSI`, `trim`, `regexReplace`, `localize "STR_key"`.

---

## 4. Scheduled and unscheduled execution

[WIKI]

| | Scheduled | Unscheduled |
|---|---|---|
| Can suspend (`sleep`, `waitUntil`) | Yes | No |
| Timing | Shares about 3 ms per frame with all other scheduled scripts | Runs to completion at once |
| Risk | Can be paused between statements and delayed over many frames | Heavy work freezes the game |
| `while` limit | None | 10,000 iterations, then the loop stops |
| Return value to caller | No, only a script handle | Yes |

**Scheduled:** `init.sqf`, `initServer.sqf`, `initPlayerLocal.sqf`, `initPlayerServer.sqf`, postInit functions, `spawn`, `execVM`, `addAction` scripts, functions run by `remoteExec`.

**Unscheduled:** event handlers, UI event handlers, triggers, object init fields, preInit functions, FSM conditions, code inside `isNil { }`, `addAction` conditions, commands run by `remoteExec`, everything run by `remoteExecCall`.

- `call` keeps the caller's environment. `spawn` and `execVM` always start scheduled code.
- `canSuspend` tells you which one you are in.
- `sleep` is only a minimum. At 20 FPS even `sleep 0.01` takes at least one 0.05 s frame.
- A long wait in a postInit function holds up mission loading.

```sqf
// Function that needs to suspend but may be called from anywhere
if (!canSuspend) exitWith { _this spawn MIS_fnc_longTask };

// Read-then-write with no interruption, from scheduled code
isNil {
    MIS_score = (missionNamespace getVariable ["MIS_score", 0]) + 1;
};
```

---

## 5. Start-up order and event scripts

### 5.1 Initialisation order

[WIKI] The wiki marks some steps as having no guaranteed order. Don't depend on neighbouring steps finishing in sequence; wait on an explicit flag.

| # | Step | Where | Environment |
|---|---|---|---|
| 1 | Functions flagged `recompile` | All | |
| 2 | preInit functions | All | Unscheduled |
| 3 | Object Init event handlers | All | Unscheduled |
| 4 | Eden entity attributes | Server | Unscheduled |
| 5 | Object init fields | All | Unscheduled |
| 6 | `init.sqs`, then `init.sqf` in **singleplayer** | SP | The game waits for it; never loop or wait here |
| 7 | Eden scenario attributes | All | Unscheduled; `player` not ready |
| 8 | Persistent (JIP) remote calls | Client | |
| 9 | Modules | All | |
| 10 | `initServer.sqf` | Server | Scheduled |
| 11 | `initPlayerLocal.sqf` | Client | Scheduled |
| 12 | `initPlayerServer.sqf` | Server, for that client | Scheduled |
| 13 | postInit functions | All | Scheduled |
| 14 | `init.sqs`, then `init.sqf` in **multiplayer** | MP | Scheduled |

`init.sqf` runs at a different point in SP and MP. Prefer `initServer.sqf` and `initPlayerLocal.sqf`.

```sqf
// End of initServer.sqf
missionNamespace setVariable ["MIS_serverReady", true, true];

// Start of initPlayerLocal.sqf
params ["_player", "_didJIP"];
waitUntil { sleep 0.1; missionNamespace getVariable ["MIS_serverReady", false] };
```

### 5.2 Event scripts

[WIKI] Create these files in the mission root and the game runs them.

| File | Runs | Arguments |
|---|---|---|
| `init.sqf` | Mission start, before the briefing | none |
| `initServer.sqf` | Server, mission start | none |
| `initPlayerLocal.sqf` | Joining player's machine, including JIP | `_player, _didJIP` |
| `initPlayerServer.sqf` | Server, when a player joins | `_playerUnit, _didJIP` |
| `onPlayerKilled.sqf` | When a player dies | `_oldUnit, _killer, _respawn, _respawnDelay` |
| `onPlayerRespawn.sqf` | Respawning player's machine | `_newUnit, _oldUnit, _respawn, _respawnDelay` |
| `exit.sqf` | Mission end, before the debriefing | `_endType` |

- Avoid `initPlayerServer.sqf`. It never runs when CfgRemoteExec restricts functions (mode 0 or 1).
- `onPlayerRespawn.sqf` also fires at mission start when `respawnOnStart` is 0 or 1, with `_oldUnit` as `objNull`. It does not when the value is -1.
- `.sqs` variants are legacy. Don't write new ones.

---

## 6. Functions Library (CfgFunctions)

[WIKI] for the class structure, root folder and init arguments. [UNVERIFIED] for path details and recompiling.

```cpp
class CfgFunctions
{
    class MIS                              // functions become MIS_fnc_<name>
    {
        class Core
        {
            file = "functions\core";       // folder for this category
            class setPhase {};             // functions\core\fn_setPhase.sqf
            class registerVars { preInit = 1; };
        };
        class Supply
        {
            file = "functions\supply";
            class addSupplyAction {};
            class requestSupplies {};
        };
    };
};
```

- In `description.ext`, paths start at the mission root. In an addon's `config.cpp`, they start at the game root and the addon path must be given.
- Without `file`, the default path is `functions\<Category>\fn_<name>.sqf`.

| Attribute | Effect |
|---|---|
| `preInit = 1` | Runs before objects initialise. Receives `["preInit"]` |
| `postInit = 1` | Runs after objects initialise. Receives `["postInit", didJIP]` |
| `preStart = 1` | Runs at game start (`config.cpp` only) |
| `recompile = 1` | Recompiles at mission start (`config.cpp` only) |
| `ext = ".fsm"` | Scripted FSM instead of `.sqf` |
| `headerType = -1` | Leaves out the automatic debug header |

- Init functions run on **every** machine. Start with `if (!isServer) exitWith {};` or `if (!hasInterface) exitWith {};` as needed.
- preInit and postInit set in an addon's `config.cpp` run in every mission the player starts.

```sqf
private _ok = ["ASSAULT"] call MIS_fnc_setPhase;             // wait for the result
private _handle = [_crate] spawn MIS_fnc_longTask;           // run in parallel
```

**Function file template**

```sqf
/*
    MIS_fnc_example
    Purpose:   One sentence.
    Runs on:   Server
    Context:   Unscheduled or scheduled
    Arguments: 0: OBJECT - unit; 1: NUMBER - radius (default 100)
    Returns:   BOOLEAN - true on success
    Example:   [player, 50] call MIS_fnc_example;
*/
params [
    ["_unit", objNull, [objNull]],
    ["_radius", 100, [0]]
];

if (!isServer) exitWith { false };
if (isNull _unit) exitWith { false };

private _nearby = _unit nearEntities ["CAManBase", _radius];
diag_log format ["[MIS] %1 units near %2", count _nearby, _unit];

true
```

During development, `allowFunctionsRecompile = 1;` in `description.ext` plus `1 call BIS_fnc_recompile;` reloads functions without restarting. Remove it before release.

---

## 7. Multiplayer

### 7.1 Machines

[UNVERIFIED]

| Machine | `isServer` | `hasInterface` | `isDedicated` |
|---|---|---|---|
| Singleplayer | true | true | false |
| Player-hosted server | true | true | false |
| Dedicated server | true | false | true |
| Client | false | true | false |
| Headless client | false | false | false |

- Server only: `if (!isServer) exitWith {};`
- Has a human player: `if (!hasInterface) exitWith {};`
- Headless client: `!isServer && !hasInterface`
- `player` is `objNull` on dedicated servers and headless clients.
- `didJIP` is true on a machine that joined after the start.

### 7.2 Locality

[UNVERIFIED]

Every object is **local** to exactly one machine, which simulates it.

| Entity | Local to |
|---|---|
| Player's unit | That player's machine |
| AI unit | The machine that owns its group. AI in a player-led group are local to the group leader's machine |
| Vehicle with a driver | The driver's machine |
| Empty or editor-placed object | The server, until ownership changes |
| Object made by script | The machine that created it |

Command pages carry these icons:

| Icon | Meaning | What to do |
|---|---|---|
| LA (local argument) | Works only where the object is local | `remoteExec [..., _object]` |
| GA (global argument) | Accepts any object | Run anywhere |
| LE (local effect) | Only this machine sees the result | Run on every machine that needs it |
| GE (global effect) | Everyone sees the result | Run **once**, normally on the server |
| SE (server execution) | Works only on the server | `remoteExec [..., 2]` |

| Typical category | Examples |
|---|---|
| Local effect | `hint`, `systemChat`, `addAction`, `cutText`, `say3D`, `hideObject`, `enableSimulation`, `setObjectTexture`, `createMarkerLocal` |
| Global effect | `createVehicle`, `createUnit`, `deleteVehicle`, `setDamage`, `createMarker`, `setObjectTextureGlobal` |
| Local argument, global effect | `setVelocity`, `setFuel`, `allowDamage`, `addWeapon`, `disableAI` |
| Server only | `hideObjectGlobal`, `enableSimulationGlobal`, `setGroupOwner`, `owner` |

Ownership commands: `local _obj`, `owner _obj` (server), `clientOwner`, `groupOwner _grp`, `_grp setGroupOwner _id` (for AI), `_obj setOwner _id` (for non-AI objects).

### 7.3 remoteExec and remoteExecCall

[WIKI]

`params remoteExec [order, targets, JIP]`

| | Functions run | Commands run |
|---|---|---|
| `remoteExec` | Scheduled | Unscheduled |
| `remoteExecCall` | Unscheduled | Unscheduled |

**Targets** (default `0`)

| Value | Runs on |
|---|---|
| `0` | Every machine, including the sender |
| `2` | The server |
| `3` and up | The client with that `clientOwner` |
| Negative, e.g. `-2` | Everyone except that machine |
| Object | The machine where it is local |
| Side | Machines whose player is on that side |
| Group | Machines whose **player** is in the group, not where the group is local |
| String | Where the object or group with that variable name is local |
| Array | Any mix of the above |

**JIP argument** (only valid with target `0` or a negative number)

| Value | Effect |
|---|---|
| `false` or `""` | Not stored |
| `true` | Stored for later joiners under a new ID, which is returned |
| Custom string | Stored under that ID; replaces the earlier entry |
| Object or group | Tied to the entity and removed when it is deleted |

**Argument shapes**

```sqf
"Hello" remoteExec ["hint", 0];                              // unary command
[["", "BLACK OUT", 2]] remoteExec ["cutText", 0];            // unary with an array: extra brackets
[_unit, "Miller"] remoteExec ["setFace", 0, _unit];          // binary: [left, right]
[_crate, _caller] remoteExec ["MIS_fnc_requestSupplies", 2]; // function: its argument array
remoteExec ["", "MIS_jip_intro"];                            // remove a stored JIP entry
```

**Things that go wrong**

- Arguments are evaluated on the **sender**. Sending `player` sends the sender's own unit. Use `player` inside the target function instead.
- `-2` skips the host's own player on a player-hosted server. Use `[0, -2] select isDedicated` for "all players".
- According to a wiki user note, `[-2, -3]` does not exclude both machines; the call runs on every client.
- Calls arrive in the order sent, but the order of stored JIP calls is not guaranteed.
- Don't remote-execute `call` or `spawn` with raw code. Send a named function, which CfgRemoteExec can whitelist.
- The function only has to exist on the target machine.
- `BIS_fnc_MP` is deprecated. Use `remoteExec`.

### 7.4 CfgRemoteExec (security)

[WIKI] for the rules. The `mode` values and `allowedTargets = 2` are [UNVERIFIED].

```cpp
class CfgRemoteExec
{
    class Functions
    {
        mode = 1;   // 0 = block all, 1 = whitelist only, 2 = allow all
        jip = 0;    // 0 = clients may not use the JIP queue, 1 = they may
        class MIS_fnc_requestSupplies { allowedTargets = 2; }; // server only
        class MIS_fnc_notify { allowedTargets = 1; };          // clients only
    };
    class Commands
    {
        mode = 0;
    };
};
```

- The rules restrict **clients** only. The server may always remote-execute anything.
- `allowedTargets`: 0 = any machine (default), 1 = clients only, 2 = server only.
- Mission config overrides campaign config, which overrides game and mod config. Whitelists are merged.
- A strict whitelist also blocks built-in and mod functions that clients send. Test on a dedicated server and read the log.

**Validate on the server** [UNVERIFIED]. A whitelisted function can still be called with forged arguments.

```sqf
if (isMultiplayer && {isRemoteExecuted} && {remoteExecutedOwner != owner _requester}) exitWith {
    diag_log format ["[MIS] Rejected request from machine %1", remoteExecutedOwner];
};
```

### 7.5 Shared state

[UNVERIFIED] except where noted.

| Need | Use | Reaches JIP players? |
|---|---|---|
| Mission-wide value | `missionNamespace setVariable ["MIS_x", _v, true]` or `publicVariable "MIS_x"` | Yes |
| Value on an object | `_obj setVariable ["MIS_x", _v, true]` | Yes |
| Send to the server only | `publicVariableServer`, or `remoteExec` to `2` | No |
| One-time event | `remoteExec` with no JIP | No |
| Lasting local effect (action, texture) | `remoteExec` with the object as JIP ID | Yes |

- Broadcast on change, never every frame. [WIKI]
- Shorter public variable names use less traffic. [WIKI]
- `addPublicVariableEventHandler` fires on receivers, not on the machine that broadcast.
- `allPlayers` includes headless clients: `allPlayers - entities "HeadlessClient_F"`.

---

## 8. Event handlers

### 8.1 Basics

[UNVERIFIED]

```sqf
private _id = _unit addEventHandler ["Killed", {
    params ["_unit", "_killer", "_instigator", "_useEffects"];
    diag_log format ["[MIS] %1 killed by %2", name _unit, name _instigator];
}];
_unit removeEventHandler ["Killed", _id];
```

- Handler code is unscheduled [WIKI]. Use `spawn` inside it if you need to wait.
- `addEventHandler` registers only on the machine that runs it. If the object changes owner, handlers that fire only where it is local must exist on the new owner too.
- `addMPEventHandler` registers on all machines from one call. Add it once, from the server.

### 8.2 Object handlers

[WIKI] Parameters in order. "Local" means it fires only where the unit is local.

| Event | Parameters | Notes |
|---|---|---|
| `HandleDamage` | unit, selection, damage, source, projectile, hitPartIndex, instigator, hitPoint, directHit, context | Local. A returned number sets that part's damage. Only the last-added handler's return counts |
| `Killed` | unit, killer, instigator, useEffects | Local |
| `Hit` | unit, source, damage, instigator | Local |
| `HitPart` | Array of [target, shooter, projectile, position, velocity, selection, ammo, vector, radius, surface, direct, instigator] | Add on the shooter's machine |
| `Dammaged` | unit, hitSelection, damage, hitPartIndex, hitPoint, shooter, projectile | Spelled with "mm". May skip minor damage |
| `Explosion` | vehicle, damage, explosionSource | |
| `Fired` | unit, weapon, muzzle, mode, ammo, magazine, projectile, gunner | Not for units firing from vehicles |
| `FiredMan` | unit, weapon, muzzle, mode, ammo, magazine, projectile, vehicle | Includes vehicle weapons |
| `FiredNear` | unit, firer, distance, weapon, muzzle, mode, ammo, gunner | |
| `Reloaded` | unit, weapon, muzzle, newMagazine, oldMagazine | Local |
| `Suppressed` | unit, distance, shooter, instigator, ammoObject, ammoClassName, ammoConfig | Local |
| `IncomingMissile` | target, ammo, vehicle, instigator, missile | |
| `GetIn` / `GetOut` | vehicle, role, unit, turret (`GetOut` adds isEject) | Add to the vehicle |
| `GetInMan` / `GetOutMan` | unit, role, vehicle, turret (`GetOutMan` adds isEject) | Add to the unit |
| `SeatSwitchedMan` | unit1, unit2, vehicle | |
| `Engine` | vehicle, engineState | |
| `Fuel` | vehicle, hasFuel | |
| `Respawn` | unit, corpse | Local |
| `InventoryOpened` | unit, targetContainer, secondaryContainer | Local. Return `true` to block the default screen |
| `InventoryClosed` | unit, targetContainer | Local |
| `ContainerOpened` / `ContainerClosed` | container, unit | |
| `Put` / `Take` | unit, container, item | |
| `SlotItemChanged` | unit, name, slot, assigned, weapon | |
| `HandleHeal` | injured, healer, isMedic, atVehicle, action | Return `true` to stop the engine's healing |
| `HandleRating` | unit, rating | Local. A returned number replaces the rating change |
| `HandleScore` | unit, object, score | Server. Return `false` to cancel the scoreboard change |
| `Local` | entity, isLocal | Fires on the old and new owner |
| `Deleted` | entity | |
| `WeaponAssembled` | unit, weapon, primaryBag, secondaryBag | |

Newer parameters: `directHit` needs 2.12, `isEject` 2.14, `context` 2.16, and `instigator` in `HitPart` 2.18.

**Scaling damage** [UNVERIFIED]. The damage value is the part's **new total**, not the amount added.

```sqf
_unit addEventHandler ["HandleDamage", {
    params ["_unit", "_selection", "_damage", "_source", "_projectile", "_hitIndex"];
    private _old = if (_hitIndex < 0) then { damage _unit } else { _unit getHitIndex _hitIndex };
    _old + (_damage - _old) * 0.5 // take half damage
}];
```

### 8.3 Multiplayer handlers

[WIKI] Added with `addMPEventHandler`.

| Event | Parameters |
|---|---|
| `MPKilled` | unit, killer, instigator, useEffects |
| `MPHit` | unit, causedBy, damage, instigator |
| `MPRespawn` | unit, corpse. Return a position to choose where the unit appears |

### 8.4 Group handlers

[WIKI]

| Event | Parameters |
|---|---|
| `UnitKilled` | group, unit, killer, instigator, useEffects |
| `EnemyDetected` | group, newTarget |
| `KnowsAboutChanged` | group, targetUnit, newKnowsAbout, oldKnowsAbout |
| `UnitJoined` / `UnitLeft` | group, unit |
| `WaypointComplete` | group, waypointIndex |
| `Empty` / `Deleted` | group |
| `Local` | group, isLocal |
| `LeaderChanged`, `CombatModeChanged`, `FormationChanged` | group, new value |

### 8.5 Projectile handlers

[WIKI] Added to the projectile object, for example inside `Fired`.

| Event | Parameters |
|---|---|
| `HitPart` | projectile, hitEntity, projectileOwner, pos, velocity, normal, components, radius, surfaceType, instigator |
| `HitExplosion` | projectile, hitEntity, projectileOwner, hitSelections, instigator |
| `Explode` | projectile, pos, velocity |
| `Deflected` | projectile, pos, velocity, hitObject |
| `Penetrated` | projectile, hitObject, surfaceType, entryPoint, exitPoint, exitVector |
| `SubmunitionCreated` | projectile, submunitionProjectile, pos, velocity |
| `Deleted` | projectile |

### 8.6 Mission handlers

[WIKI] Added with `addMissionEventHandler`. They fire only on the machine where they were added. Rows marked * have names or parameters filled in from general knowledge, so check those.

| Event | Parameters | Notes |
|---|---|---|
| `EntityKilled` | unit, killer, instigator, useEffects | Best place for kill tracking |
| `EntityRespawned` * | newEntity, oldEntity | |
| `EntityCreated` * | entity | |
| `EntityDeleted` * | entity | |
| `ProjectileCreated` * | projectile | |
| `EachFrame` | none | Runs every frame; keep it tiny |
| `Draw3D` | none | Clients only. Stops when the UI loses focus |
| `Map` * | mapIsOpened, mapIsForced | |
| `MapSingleClick` | units, pos, alt, shift | Can't cancel the click |
| `MarkerCreated` | marker, channelNumber, owner, local | |
| `MarkerDeleted` | marker, local, deleter | |
| `HandleChatMessage` | channel, owner, from, text, person, name, strID, forcedDisplay, isPlayerMessage, sentenceType, chatMessageType, params | Client. Return `true` to block, a string to replace the text, `[from, text]` to replace both |
| `PlayerConnected` * | id, uid, name, jip, owner, idstr | |
| `PlayerDisconnected` * | id, uid, name, jip, owner, idstr | |
| `HandleDisconnect` * | unit, id, uid, name | Server only. Return `true` to keep the unit alive as AI |
| `OnUserSelectedPlayer` * | networkId, playerObject, attempts | |
| `OnUserAdminStateChanged` * | networkId, loggedIn, votedIn | |
| `PlayerViewChanged` | oldUnit, newUnit, vehicleIn, oldCameraOn, newCameraOn, uav | |
| `GroupCreated` / `GroupDeleted` | group | The group is still empty when created |
| `TeamSwitch` | previousUnit, newUnit | |
| `Loaded` | saveType | |
| `Ended` | endType | |
| `MPEnded` | none | Server and clients |
| `ScriptError` | errorText, sourceFile, lineNumber, errorPos, content, stackTraceOutput | Useful for logging. Confirm the order on the wiki |

Since 2.04 a third element passes data, which is read as `_thisArgs`:

```sqf
addMissionEventHandler ["EntityKilled", {
    params ["_unit", "_killer", "_instigator"];
    _thisArgs params ["_tag"];
    diag_log format ["[%1] %2 died", _tag, _unit];
}, ["MIS"]];
```

---

## 9. description.ext

[WIKI] for the attribute meanings below. The `Header`, `Params` and `CfgDebriefing` samples are [UNVERIFIED].

```cpp
author = "Your name";
onLoadName = "Operation Example";
onLoadMission = "One-line description";
loadScreen = "images\load.jpg";

respawn = "BASE";
respawnDelay = 15;
respawnOnStart = -1;
respawnTemplates[] = {"MenuPosition"};

disabledAI = 1;
joinUnassigned = 1;
enableDebugConsole = 1;

corpseLimit = 20;
corpseRemovalMinTime = 60;
corpseRemovalMaxTime = 600;
wreckLimit = 10;
wreckRemovalMinTime = 120;
wreckRemovalMaxTime = 1200;

class Header
{
    gameType = Coop;
    minPlayers = 1;
    maxPlayers = 12;
};

class Params
{
    class EnemyLevel
    {
        title = "Enemy strength";
        values[] = {1, 2, 3};
        texts[] = {"Light", "Normal", "Heavy"};
        default = 2;
    };
};

class CfgDebriefing
{
    class MIS_Victory
    {
        title = "Mission complete";
        subtitle = "Area secured";
        description = "All objectives were completed.";
    };
};

#include "config\CfgFunctions.hpp"
#include "config\CfgRemoteExec.hpp"
```

| Attribute | Meaning |
|---|---|
| `disabledAI` | 1 removes unfilled playable units. 0 (default) leaves them as AI |
| `joinUnassigned` | 0 places new players on the smallest side. Default 1 |
| `enableDebugConsole` | 0 editor only (default), 1 also SP, host and admins, 2 everyone. Never ship 2 in multiplayer |
| `corpseLimit`, `wreckLimit` | Default 15. Above the limit, anything older than the Min time is removed |
| `corpseRemovalMinTime`, `corpseRemovalMaxTime` | Defaults 10 s and 3600 s. Same defaults for wrecks |
| `minScore`, `avgScore`, `maxScore` | Must rise in that order, or the game can freeze at mission end |
| `briefing`, `debriefing` | 0 skips each screen |
| `showGPS`, `showMap`, `showCompass`, `showWatch`, `showUAVFeed` | 0 hides the element |
| `allowFunctionsLog` | 1 lets functions write to the log |
| `onPauseScript` | Script run when the pause menu opens. Uses a separate namespace |
| `CfgSounds`, `CfgMusic`, `CfgRadio`, `CfgIdentities` | Custom media and identities |

Config syntax differs from SQF: arrays are `name[] = {1, 2};`, and every class closes with `};`.

```sqf
private _level = ["EnemyLevel", 2] call BIS_fnc_getParamValue;        // read a lobby parameter
["MIS_Victory", true] remoteExec ["BIS_fnc_endMission", 0];           // end for everyone, from the server
private _limit = getNumber (missionConfigFile >> "corpseLimit");      // read any config value
```

`CfgDisabledCommands` (1.66+) can block chosen commands. The block starts at mission start, so preInit code can still use them. [WIKI]

---

## 10. Respawn

[WIKI]

| ID | Name | Behaviour | Default templates |
|---|---|---|---|
| 0 | `NONE` | No respawn | |
| 1 | `BIRD` | Seagull | Spectator, EndMission |
| 2 | `INSTANT` | Where the player died | Instant, Counter |
| 3 | `BASE` | At respawn markers | Base, Counter |
| 4 | `GROUP` | Next playable unit in the group | Group, EndMission |
| 5 | `SIDE` | Next playable unit on the side | Side, EndMission |

**Markers for BASE:** `respawn_west`, `respawn_east`, `respawn_guerrila` (this exact spelling), `respawn_civilian`, or plain `respawn` as a fallback. Add any suffix for several points (`respawn_west_1`). Vehicles use `respawn_vehicle_west` and so on. With no markers, players return to their start position.

| Template | Effect |
|---|---|
| `MenuPosition` | Pick a respawn point on the map |
| `MenuInventory` | Pick a loadout added with `BIS_fnc_addRespawnInventory` |
| `Tickets` | Limited respawns. Unlimited until `BIS_fnc_respawnTickets` is called |
| `Wave` | Respawn in groups every `respawnDelay` seconds |
| `Counter` | Countdown |
| `Spectator` | Spectator view while waiting |
| `EndMission` | Fails the mission when everyone is dead or tickets run out |

- Template names are case-sensitive.
- Per-side lists: `respawnTemplatesWest[]`, `...East[]`, `...Guer[]`, `...Civ[]`, `...Virtual[]` (Zeus).
- `MenuPosition` and `Spectator` conflict unless the `BIS_respSpec...` options are set in `initPlayerLocal.sqf`.
- Actions stay on the corpse, so add them again after respawn.

[UNVERIFIED] helper calls, run on the server:

```sqf
[west, 20] call BIS_fnc_respawnTickets;
[west, "marker_fob", "Forward base"] call BIS_fnc_addRespawnPosition;
```

**Keep the loadout after death** (`initPlayerLocal.sqf`)

```sqf
player addEventHandler ["Killed", {
    params ["_unit"];
    MIS_savedLoadout = getUnitLoadout _unit;
}];
player addEventHandler ["Respawn", {
    params ["_unit", "_corpse"];
    if (!isNil "MIS_savedLoadout") then { _unit setUnitLoadout MIS_savedLoadout };
}];
```

---

## 11. Tasks, triggers and markers

[UNVERIFIED] The Task Framework page could not be read. Check `/wiki/BIS_fnc_taskCreate` before relying on argument order.

### 11.1 Tasks

`[owner, taskID, description, destination, state, priority, showNotification, type, visibleIn3D] call BIS_fnc_taskCreate`

| Argument | Values |
|---|---|
| owner | `true` (all players), side, group, unit, or an array of them |
| taskID | String, or `[id, parentId]` for a subtask |
| description | `[text, title, markerText]` |
| destination | Object, position or `objNull` |
| state | `"CREATED"`, `"ASSIGNED"`, `"AUTOASSIGNED"`, `"SUCCEEDED"`, `"FAILED"`, `"CANCELED"` |
| priority | Number, `-1` for none |
| type | Icon name such as `"attack"`, `"defend"`, `"destroy"`, `"search"` |

Create and update tasks **once, on the server**. The framework synchronises clients and JIP players.

```sqf
[
    west,
    "MIS_task_radar",
    ["Destroy the radar station.", "Destroy radar", "Radar"],
    MIS_radar,
    "CREATED",
    1,
    true,
    "destroy"
] call BIS_fnc_taskCreate;

["MIS_task_radar", "SUCCEEDED"] call BIS_fnc_taskSetState;
private _done = ("MIS_task_radar" call BIS_fnc_taskState) == "SUCCEEDED";
```

Others: `BIS_fnc_taskExists`, `BIS_fnc_taskSetDestination`, `BIS_fnc_taskCompleted`, `BIS_fnc_deleteTask`.

### 11.2 Triggers

```sqf
private _trigger = createTrigger ["EmptyDetector", getMarkerPos "zone_a", false]; // false = local
_trigger setTriggerArea [100, 100, 0, false];           // a, b, angle, isRectangle
_trigger setTriggerActivation ["WEST", "PRESENT", false];
_trigger setTriggerStatements [
    "this",
    "[thisTrigger, thisList] call MIS_fnc_zoneEntered",
    ""
];
```

- Conditions are re-checked about every 0.5 s and run unscheduled.
- Editor triggers run on every machine unless set to "Server Only".
- For complex logic, a server loop calling a function is easier to debug.

### 11.3 Markers

- `createMarker`, `setMarkerType`, `setMarkerText`, `setMarkerColor` are global. The `...Local` versions affect one machine.
- Each global marker command resends the whole marker. Set properties with the local versions and finish with one global command.

```sqf
private _marker = createMarkerLocal ["MIS_objective", getPosATL MIS_radar];
_marker setMarkerTypeLocal "mil_objective";
_marker setMarkerColorLocal "ColorRed";
_marker setMarkerText "Radar"; // global: sends everything
```

---

## 12. Player actions

### 12.1 addAction

[WIKI] `_id = object addAction [title, script, arguments, priority, showWindow, hideOnUse, shortcut, condition, radius, unconscious, selection, memoryPoint]`

| Argument | Default | Notes |
|---|---|---|
| title | required | Structured text; escape `<` and `>` |
| script | required | Code, code string or file path. Runs scheduled |
| arguments | `nil` | |
| priority | `1.5` | Higher sits higher in the menu |
| showWindow | `true` | On-screen prompt |
| hideOnUse | `true` | |
| shortcut | `""` | Input action name |
| condition | `"true"` | **String**, checked every frame. Keep it cheap |
| radius | `50` | Metres; 50 is also the maximum |
| unconscious | `false` | |
| selection, memoryPoint | `""` | Attach to part of the model |

- Script receives `params ["_target", "_caller", "_actionId", "_arguments"]`.
- Condition can use `_target`, `_this` (the player looking), `_originalTarget`, `_actionId`.
- Local effect: each client needs the action. A dedicated server ignores the command.
- Remove with `removeAction` and the ID. IDs can differ between machines, and `remoteExec` does not return one.

### 12.2 Hold actions

[UNVERIFIED] Order: target, title, idleIcon, progressIcon, condShow, condProgress, codeStart, codeProgress, codeCompleted, codeInterrupted, arguments, duration, priority, removeCompleted, showUnconscious.

```sqf
[
    _terminal,
    "Hack terminal",
    "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_hack_ca.paa",
    "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_hack_ca.paa",
    "_this distance _target < 3",
    "_caller distance _target < 3",
    {},
    {},
    {
        params ["_target", "_caller", "_actionId", "_arguments"];
        [_target, _caller] remoteExecCall ["MIS_fnc_terminalHacked", 2];
    },
    {},
    [],
    10,
    0,
    true,
    false
] call BIS_fnc_holdActionAdd;
```

---

## 13. AI, spawning and headless clients

[UNVERIFIED]

### 13.1 Positions

| Format | Height measured from | Commands |
|---|---|---|
| ATL | Terrain | `getPosATL`, `setPosATL` |
| ASL | Sea level | `getPosASL`, `setPosASL` |
| AGL | Terrain, or waves over water | `ASLToAGL`, `modelToWorld` |
| AGLS | Surface below, including roofs | `getPos`, `position` |

Don't mix formats. Convert with `ATLToASL`, `ASLToATL`, `AGLToASL`, `ASLToAGL`.

### 13.2 Spawning

```sqf
private _group = createGroup [east, true]; // true = delete when empty
private _unit = _group createUnit ["O_Soldier_F", _position, [], 5, "NONE"];
[_unit] joinSilent _group; // fixes the side if the class belongs to another side

private _truck = createVehicle ["O_Truck_03_transport_F", _position, [], 0, "NONE"];
createVehicleCrew _truck;

private _waypoint = _group addWaypoint [_target, 20];
_waypoint setWaypointType "SAD";
_waypoint setWaypointBehaviour "AWARE";
_waypoint setWaypointSpeed "NORMAL";
```

- Spawn AI on the server or a headless client, once.
- Clean up with `deleteVehicle` for units, vehicles and objects, and `deleteGroup` for empty groups. Each side has a limited number of groups.
- Use `BIS_fnc_findSafePos`, `BIS_fnc_spawnGroup`, `BIS_fnc_taskPatrol` and `BIS_fnc_taskDefend` before writing your own.
- Behaviour commands: `setBehaviour`, `setCombatMode`, `setSpeedMode`, `setFormation`, `doMove`, `doTarget`, `doFire`, `disableAI`, `setSkill`.

### 13.3 Headless clients

- In Eden, place a **Headless Client** virtual entity, make it playable and give it a variable name such as `HC1`.
- In `server.cfg`, list its address in `headlessClients[]` and `localClient[]`.
- Start it with `-client -connect=<ip> -port=<port> -password=<password>`.
- Move AI from the server with `_group setGroupOwner (owner HC1)`.
- After a move, event handlers and local variables on the old owner don't follow. Add them again on the new one.
- If the headless client drops, its AI goes back to the server. Handle both cases.

---

## 14. User interface

[UNVERIFIED]

- Dialogs (take over the mouse): define a class in `description.ext`, open with `createDialog "MIS_Menu"`, close with `closeDialog 0`.
- HUD overlays: define them inside `class RscTitles` and show with `"MIS_hud" cutRsc ["MIS_Hud", "PLAIN"]`.
- Find controls: `(findDisplay 9000) displayCtrl 9001`. Common displays: `46` main game, `12` map.
- Position with `safezoneX`, `safezoneY`, `safezoneW`, `safezoneH`.
- Store displays in `uiNamespace`. In scheduled scripts that hold displays or controls in locals, call `disableSerialization` first.
- UI exists only where `hasInterface` is true.
- Quick feedback: `hint`, `hintSilent`, `systemChat`, `cutText`, `titleText`, `BIS_fnc_showNotification` (with `CfgNotifications`), `BIS_fnc_dynamicText`.

```sqf
waitUntil { sleep 0.1; !isNull findDisplay 46 };
(findDisplay 46) displayAddEventHandler ["KeyDown", {
    params ["_display", "_key", "_shift", "_ctrl", "_alt"];
    if (_key == 35 && _ctrl) exitWith { [] call MIS_fnc_openMenu; true }; // Ctrl+H; true = swallow the key
    false
}];
```

---

## 15. Performance

[WIKI] Speed claims are the wiki's own and depend on game version.

| Prefer | Over | Why |
|---|---|---|
| `a && { b }` | `a && b` when `b` is costly | Stops early |
| `findIf` | `count` or `forEach` to test "any" | Stops at the first match |
| `for` | `forEach` when `_x` isn't needed | About twice as fast |
| `pushBack`, `append` | `_a = _a + [_x]` | No new array each time |
| `deleteAt`, `deleteRange` | `_a - [_x]` for one removal | Cheaper |
| `joinString` on an array | Repeated `_s = _s + "..."` | Cost grows with length |
| `nearEntities` | `nearestObjects` for units and vehicles, especially beyond 100 m | Much faster |
| `isEqualType` | `typeName` comparisons | Much faster |
| `params` | `BIS_fnc_param` | About 14 times faster |
| `linearConversion`, `selectRandomWeighted`, `vectorMultiply` | Their `BIS_fnc_` versions | 6 to 9 times faster |
| CfgFunctions function | Repeated `execVM` | Compiled once |
| Local copy of a global | Reading the global in a loop | Faster lookup |

- Do heavy work on the server and send only results.
- Never broadcast variables at high frequency.
- Put the cheapest test first in a condition.

[UNVERIFIED]

- Replace `while { true }` polling with event handlers wherever one exists.
- Enable Dynamic Simulation for distant AI: `enableDynamicSimulationSystem true;` and `_group enableDynamicSimulation true;`.
- Watch `diag_fps` on the server. Active AI is usually the largest cost.
- Spread large spawns over time with a short `sleep` between units.

---

## 16. Debugging and testing

[UNVERIFIED]

- Launch with `-showScriptErrors`. Logs (`.rpt`) are in `%LOCALAPPDATA%\Arma 3`.
- `diag_log` writes to the log. `systemChat` shows text on this machine only.
- Debug console: run code locally, on the server or everywhere, watch expressions, and time code.
- `diag_activeSQFScripts` lists running scheduled scripts. `diag_tickTime` measures durations.
- The Functions Viewer in Eden shows the source and header of every `BIS_fnc_` function. It is the best offline reference.
- The Config Viewer shows real class names. Never guess a class name.

| Error text | Usual cause |
|---|---|
| `Undefined variable in expression` | Local not passed into `spawn` or a handler, a typo, or a global not yet broadcast |
| `Missing ;` | Missing semicolon on the **previous** line, or an unknown command |
| `Generic error in expression` | Wrong type or value, or suspending in unscheduled code |
| `Type X, expected Y` | Wrong argument type or a precedence mistake |
| `Zero divisor` | Often an array index out of range, not only division |
| `Script ... not found` | Wrong path, missing `fn_` prefix or wrong CfgFunctions category |

**Test matrix before release**

1. Editor preview (singleplayer).
2. Player-hosted multiplayer.
3. Dedicated server with two clients. Most locality bugs show up only here.
4. A client that joins late.
5. Death, respawn, disconnect and reconnect.
6. Headless client connected, then dropped mid-mission.

---

## 17. Common mistakes

| Mistake | Fix |
|---|---|
| `hint` in `initServer.sqf` shows nothing on a dedicated server | `remoteExec` it to clients |
| Vehicle spawned in `init.sqf` appears once per player | Spawn it only on the server |
| Action missing for late joiners | `remoteExec` with the object as JIP argument |
| `_unit` undefined inside `spawn` or a handler | Pass it: `[_unit] spawn { params ["_unit"]; ... }` |
| `sleep` in an event handler | `spawn` the waiting part |
| Changing a copied array also changes the original | Copy with `+_array` |
| Object init field code runs again for every joining player | Move it to `initServer.sqf`, or guard with `isServer` |
| `if (_flag == true)` | `if (_flag) then { ... }` |
| `_count += 1` | `_count = _count + 1` |
| `while { true }` with no `sleep` | Add a delay and an exit condition |
| Damage doubled with several `HandleDamage` handlers | Keep one handler; only the last return value counts |
| `exitWith` inside `forEach` expected to leave the function | Store the result, then test it after the loop |
| Names of public variables clash with a mod | Prefix with the tag |

---

## 18. Worked patterns

[UNVERIFIED] These apply the rules above. All use the `MIS` tag.

Register each function in CfgFunctions first: `Core` (setPhase, notify, savePlayer), `Supply` (addSupplyAction, requestSupplies), `Enemy` (spawnWave, runWaves). Functions called here but not listed, such as `MIS_fnc_checkObjectives`, `MIS_fnc_startExtraction` and `MIS_fnc_openMenu`, are placeholders for the mission's own logic.

### 18.1 Client requests, server decides

`functions/supply/fn_addSupplyAction.sqf` (every client)

```sqf
params [["_crate", objNull, [objNull]]];
if (!hasInterface || {isNull _crate}) exitWith {};

_crate addAction [
    "Request supplies",
    {
        params ["_target", "_caller", "_actionId", "_arguments"];
        [_target, _caller] remoteExecCall ["MIS_fnc_requestSupplies", 2];
    },
    nil,
    1.5,
    true,
    true,
    "",
    "alive _target && {isNull objectParent _this}",
    3
];
```

`functions/supply/fn_requestSupplies.sqf` (server)

```sqf
params [
    ["_crate", objNull, [objNull]],
    ["_requester", objNull, [objNull]]
];
if (!isServer) exitWith {};
if (isNull _crate || {!alive _requester}) exitWith {};

// Never trust the client: check who sent this and whether it is plausible
if (isMultiplayer && {isRemoteExecuted} && {remoteExecutedOwner != owner _requester}) exitWith {
    diag_log format ["[MIS] Rejected supply request from machine %1", remoteExecutedOwner];
};
if (_requester distance _crate > 10) exitWith {};

private _left = _crate getVariable ["MIS_suppliesLeft", 3];
if (_left <= 0) exitWith {
    ["No supplies left."] remoteExecCall ["MIS_fnc_notify", _requester];
};

_crate setVariable ["MIS_suppliesLeft", _left - 1, true];
_crate addMagazineCargoGlobal ["30Rnd_65x39_caseless_mag", 10];
[format ["Supplies delivered. %1 left.", _left - 1]] remoteExecCall ["MIS_fnc_notify", _requester];
```

`functions/core/fn_notify.sqf` (client)

```sqf
params [["_text", "", [""]]];
if (!hasInterface) exitWith {};
systemChat _text;
```

Creating the crate with a JIP-safe action (server):

```sqf
private _crate = createVehicle ["B_supplyCrate_F", getMarkerPos "supply", [], 0, "NONE"];
[_crate] remoteExecCall ["MIS_fnc_addSupplyAction", 0, _crate];
```

### 18.2 Mission phases

`functions/core/fn_setPhase.sqf` (server)

```sqf
params [["_phase", "", [""]]];
if (!isServer) exitWith { false };
if !(_phase in ["SETUP", "ASSAULT", "EXTRACT", "ENDED"]) exitWith {
    diag_log format ["[MIS] Unknown phase: %1", _phase];
    false
};

private _old = missionNamespace getVariable ["MIS_phase", ""];
if (_old == _phase) exitWith { false };

missionNamespace setVariable ["MIS_phase", _phase, true];
diag_log format ["[MIS] Phase %1 -> %2", _old, _phase];

switch (_phase) do {
    case "ASSAULT": { [] spawn MIS_fnc_runWaves };
    case "EXTRACT": { [] call MIS_fnc_startExtraction };
    case "ENDED": { ["MIS_Victory", true] remoteExec ["BIS_fnc_endMission", 0] };
    default {};
};
true
```

`initServer.sqf`

```sqf
["SETUP"] call MIS_fnc_setPhase;
missionNamespace setVariable ["MIS_serverReady", true, true];

[] spawn {
    while { MIS_phase != "ENDED" } do {
        [] call MIS_fnc_checkObjectives;
        sleep 2;
    };
};
```

### 18.3 Enemy waves

`functions/enemy/fn_spawnWave.sqf` (server or headless client)

```sqf
params [
    ["_centre", [0, 0, 0], [[]], [2, 3]],
    ["_side", east, [east]],
    ["_classes", [], [[]]],
    ["_radius", 300, [0]]
];
if (_classes isEqualTo []) exitWith { grpNull };

private _group = createGroup [_side, true];
private _start = [_centre, _radius * 0.8, _radius, 5, 0, 0.5, 0] call BIS_fnc_findSafePos;

{
    private _unit = _group createUnit [_x, _start, [], 10, "NONE"];
    [_unit] joinSilent _group;
    if (canSuspend) then { sleep 0.2 }; // spread the load when possible
} forEach _classes;

private _waypoint = _group addWaypoint [_centre, 25];
_waypoint setWaypointType "SAD";
_group
```

`functions/enemy/fn_runWaves.sqf` (server, scheduled)

```sqf
private _classes = ["O_Soldier_SL_F", "O_Soldier_F", "O_Soldier_AR_F", "O_medic_F"];

for "_wave" from 1 to 5 do {
    private _group = [getMarkerPos "objective", east, _classes, 350] call MIS_fnc_spawnWave;
    waitUntil { sleep 5; units _group findIf { alive _x } == -1 };
    [format ["Wave %1 cleared.", _wave]] remoteExec ["MIS_fnc_notify", [0, -2] select isDedicated];
    sleep 30;
};
["EXTRACT"] call MIS_fnc_setPhase;
```

### 18.4 Saving players between sessions

`functions/core/fn_savePlayer.sqf` (server)

```sqf
params [
    ["_unit", objNull, [objNull]],
    ["_uid", "", [""]]
];
if (!isServer || {isNull _unit} || {_uid == ""}) exitWith { false };

private _record = [getPosATL _unit, getDir _unit, getUnitLoadout _unit];
profileNamespace setVariable [format ["MIS_player_%1", _uid], _record];
saveProfileNamespace;
true
```

In `initServer.sqf`:

```sqf
addMissionEventHandler ["HandleDisconnect", {
    params ["_unit", "_id", "_uid", "_name"];
    [_unit, _uid] call MIS_fnc_savePlayer;
    false
}];
```

Save plain data only (numbers, strings, arrays). Object references don't survive a restart.

### 18.5 3D objective icon

Client, for example in `initPlayerLocal.sqf`:

```sqf
MIS_iconHandler = addMissionEventHandler ["Draw3D", {
    if (isNil "MIS_radar" || {!alive MIS_radar}) exitWith {
        removeMissionEventHandler ["Draw3D", _thisEventHandler];
    };
    drawIcon3D [
        "\a3\ui_f\data\map\markers\military\objective_ca.paa",
        [1, 0.3, 0.2, 1],
        ASLToAGL getPosASL MIS_radar,
        1, 1, 0,
        format ["Radar %1 m", round (player distance MIS_radar)]
    ];
}];
```

---

## 19. Style and lookup

### 19.1 Style

[WIKI]

- Consistency beats any single rule. Indent with 2 or 4 spaces, or tabs, never a mix.
- `camelCase` for variables and functions, `UPPER_CASE` for `#define` constants.
- Use descriptive names. `_i` is fine for a loop counter; `_u` for a uniform is not.
- Comments explain why, not what.
- Move repeated code into functions. Don't use macros as functions.
- Keep nesting shallow with early exits.
- Don't obfuscate. It gives no real protection and slows compilation.

### 19.2 Commands and functions by topic

[UNVERIFIED] Look up each one before first use.

| Topic | Names |
|---|---|
| Players | `player`, `allPlayers`, `getPlayerUID`, `name`, `isPlayer`, `side group _unit` |
| Units and groups | `units`, `group`, `leader`, `allUnits`, `allGroups`, `alive`, `lifeState`, `incapacitatedState` |
| Vehicles | `objectParent`, `crew`, `driver`, `fullCrew`, `moveInDriver`, `moveInCargo`, `setVehicleAmmo`, `setFuel`, `lock` |
| Finding things | `nearEntities`, `nearestObjects`, `nearestTerrainObjects`, `entities`, `inArea`, `inAreaArray`, `lineIntersectsSurfaces` |
| Position | `distance`, `distance2D`, `getPosATL`, `setPosATL`, `getDir`, `setDir`, `setVectorDirAndUp`, `attachTo`, `BIS_fnc_findSafePos` |
| Inventory | `getUnitLoadout`, `setUnitLoadout`, `addItemToVest`, `addMagazines`, `addMagazineCargoGlobal`, `clearItemCargoGlobal` |
| Time and weather | `time`, `serverTime`, `setDate`, `setTimeMultiplier`, `setOvercast`, `setRain`, `setFog`, `forceWeatherChange` |
| Sound | `playSound`, `playSound3D`, `say3D`, `playMusic` |
| Config | `configFile`, `missionConfigFile`, `getText`, `getNumber`, `getArray`, `isClass`, `configClasses` |
| Zeus | `addCuratorEditableObjects`, `allCurators`, `getAssignedCuratorLogic` |
| Ending | `BIS_fnc_endMission`, `BIS_fnc_endMissionServer` |

### 19.3 Where to look

- Any command or function: `https://community.bistudio.com/wiki/<exactName>`
- All commands: `https://community.bistudio.com/wiki/Category:Arma_3:_Scripting_Commands`
- All functions: `https://community.bistudio.com/wiki/Category:Arma_3:_Functions`
- Source of a `BIS_fnc_` function: the in-game Functions Viewer
- Class names: the in-game Config Viewer, or right-click an object in Eden and choose "Log > Log Classes to Clipboard"

---

## 20. Sources and gaps

**Read for this guide** (some came from stored copies, so recent edits may be missing):

- https://community.bistudio.com/wiki/addAction
- https://community.bistudio.com/wiki/Scheduler
- https://community.bistudio.com/wiki/Arma_3:_Remote_Execution
- https://community.bistudio.com/wiki/remoteExec
- https://community.bistudio.com/wiki/Event_Scripts
- https://community.bistudio.com/wiki/Initialisation_Order
- https://community.bistudio.com/wiki/Arma_3:_Event_Handlers
- https://community.bistudio.com/wiki/Arma_3:_Mission_Event_Handlers
- https://community.bistudio.com/wiki/Description.ext
- https://community.bistudio.com/wiki/Code_Optimisation
- https://community.bistudio.com/wiki/Code_Best_Practices
- https://community.bistudio.com/wiki/Variables
- https://community.bistudio.com/wiki/Magic_Variables
- https://community.bistudio.com/wiki/HashMap
- https://community.bistudio.com/wiki/Arma_3:_Respawn

**Read only in part** (search extracts):

- https://community.bistudio.com/wiki/Arma_3:_Functions_Library
- https://community.bistudio.com/wiki/Arma_3:_CfgRemoteExec
- https://community.bistudio.com/wiki?title=Arma_3%3A_CfgDisabledCommands
- https://community.bistudio.com/wiki/User:Larrow/CfgFunctionsAdvanced (a user page)

**Could not be read. Check these first when working on the topic:**

- https://community.bistudio.com/wiki/SQF_Syntax (section 3)
- https://community.bistudio.com/wiki/Multiplayer_Scripting (sections 7.1, 7.2, 7.5)
- https://community.bistudio.com/wiki/Arma_3:_Task_Framework (section 11)
- https://community.bistudio.com/wiki/Arma_3:_Headless_Client (section 13.3)

**Not covered:** the full command reference, curator (Zeus) and UI event handler parameters, addon and config modding, FSM authoring, animations, particle effects, CBA and ACE APIs.
