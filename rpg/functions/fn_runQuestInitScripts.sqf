// Server, internal: runs the init.sqf of every quest at mission start, before any steps.sqf. Each one runs
// to its end before the next, so they are unscheduled: a script that waits must do so in a spawn.
if (!isServer) exitWith {};

{
    private _questId = _x select 0;
    private _initPath = _x select 11;
    if (_initPath isNotEqualTo "") then {
        private _initCode = compile (preprocessFileLineNumbers _initPath);
        isNil {[_questId] call _initCode};
    };
} forEach RPG_questDefinitions;
