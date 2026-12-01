if (!isServer) exitWith {};

{
    private _initPath = _x param [11, ""];
    if (_initPath isNotEqualTo "") then {
        private _questId = _x select 0;
        private _initCode = compile (preprocessFileLineNumbers _initPath);
        // Each script runs in its own scheduled thread so it may use sleep/waitUntil.
        [_questId, _initCode] spawn {
            params ["_questId", "_initCode"];
            [_questId] call _initCode;
        };
    };
} forEach RPG_questDefinitions;
