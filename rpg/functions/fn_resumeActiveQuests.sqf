if (!isServer) exitWith {};

{
    private _definition = _x;
    private _questId = _definition select 0;
    if ((RPG_questStates getOrDefault [_questId, "available"]) isEqualTo "active") then {
        private _spawnSets = _definition select 8;
        private _resumePath = _definition select 9;
        private _savedSetIds = [];
        {
            _x params ["_spawnSetId", "_layerName", "_triggerName"];
            private _stateKey = format ["%1:%2", _questId, _spawnSetId];
            if ((RPG_savedSpawnSetStates getOrDefault [_stateKey, ""]) in ["spawned", "cleared"]) then {
                _savedSetIds pushBack _spawnSetId;
            };
        } forEach _spawnSets;

        if (_resumePath isNotEqualTo "") then {
            private _checkpoint = RPG_questCheckpoints getOrDefault [_questId, ["", []]];
            private _resumeCode = compile (preprocessFileLineNumbers _resumePath);
            [_questId, _checkpoint, _savedSetIds] call _resumeCode;

            {
                private _stateKey = format ["%1:%2", _questId, _x];
                if ((RPG_questSpawnSetStates getOrDefault [_stateKey, ""]) isEqualTo "") then {
                    RPG_questSpawnSetStates set [_stateKey, "spawned"];
                };
            } forEach _savedSetIds;
        } else {
            {
                _x params ["_spawnSetId", "_layerName", "_triggerName"];
                private _stateKey = format ["%1:%2", _questId, _spawnSetId];
                private _wasSpawned = (RPG_savedSpawnSetStates getOrDefault [_stateKey, ""]) in ["spawned", "cleared"];
                if (_triggerName isEqualTo "" || {_wasSpawned}) then {
                    [_questId, _spawnSetId] call RPG_fnc_spawnQuestSet;
                };
            } forEach _spawnSets;
        };

        private _bindResult = [_questId] call RPG_fnc_bindQuestTriggers;
        if !(_bindResult select 0) then {
            diag_log format [
                "[RPG] Could not restore quest '%1': missing trigger '%2'.",
                _questId,
                _bindResult select 1
            ];
        };
        [_questId] call RPG_fnc_runQuestSteps;
        [] call RPG_fnc_markCampaignDirty;
    };
} forEach RPG_questDefinitions;
