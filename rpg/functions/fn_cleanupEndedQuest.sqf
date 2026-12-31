// Server, internal: removes the layers of a quest that has just ended, after RPG_questCleanupDelay, so that
// nothing vanishes in front of the players at that moment.
params ["_questId"];

if (!isServer) exitWith {};
[_questId] spawn {
    sleep RPG_questCleanupDelay;
    _this call RPG_fnc_cleanupQuest;
};
