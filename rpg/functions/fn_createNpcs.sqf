// Server, scheduled: creates the NPCs of agents.sqf and returns when all of them exist. The quest
// start in RPG_fnc_initQuestSystem calls this before it runs any quest code.
// The export runs in its own thread, so that a broken paste or an NPC that never finishes cannot
// stop the mission start. NPCs that are missing afterwards are reported in the RPT log.
if (!isServer) exitWith {};

private _code = preprocessFileLineNumbers "agents.sqf";
// setName does not work on units in multiplayer, so each exported name is also stored in
// RPG_dialogueName, which the server sends to every player with the dialogue.
_code = _code regexReplace [
    '_this\s+setname\s+("[^"]*"(?:"[^"]*")*)/gi',
    '$&; _this setVariable ["RPG_dialogueName", $1, true]'
];
// Eden variable names: the export assigns them as "RPG_lu_npc_victor = _this;".
private _names = (_code regexFind ['\b([A-Za-z]\w*)\s*=\s*_this\s*;/g']) apply {(_x select 1) select 0};

private _thread = [_code] spawn {
    params ["_code"];
    [] call compile _code;
};
private _deadline = diag_tickTime + 30;
waitUntil {scriptDone _thread || {diag_tickTime >= _deadline}};
if (!scriptDone _thread) then {
    diag_log "[RPG] agents.sqf did not finish within 30 seconds; quests start without waiting for the rest of its NPCs.";
};

{
    if (isNull (missionNamespace getVariable [_x, objNull])) then {
        diag_log format ["[RPG] NPC '%1' from agents.sqf was not created. Quests that need it will not work.", _x];
        // Quest code can still read the name without a script error.
        missionNamespace setVariable [_x, objNull];
    };
} forEach _names;
