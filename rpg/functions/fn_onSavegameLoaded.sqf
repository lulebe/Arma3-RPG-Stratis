// Every machine: runs after an Arma savegame was loaded (mission event "Loaded", registered in
// initPlayerLocal.sqf). The engine restores the world, variables and running scripts. This
// repairs what lies outside the savegame: the campaign save, the UI, and the engine's clocks.
if (isServer) then {
    // The campaign save may be from later than this savegame, so replace it with the loaded state.
    call RPG_fnc_saveCampaignState;

    {
        // serverTime is not part of a savegame, but the HUD counts down with it.
        if (_x getVariable ["RPG_isDowned", false]) then {
            private _remaining = ((_x getVariable ["RPG_downedDeadline", time]) - time) max 0;
            _x setVariable ["RPG_downedUntil", serverTime + _remaining, true];
        };
        private _characterId = [_x] call RPG_fnc_getCharacterId;
        if (_characterId isNotEqualTo "") then {[_characterId] call RPG_fnc_publishState};
    } forEach allPlayers;
};

if (!hasInterface) exitWith {};
[] spawn {
    waitUntil {!isNull player};
    call RPG_fnc_initHomeMap;
    call RPG_fnc_initSkillKeys;
    call RPG_fnc_initLootBlock;

    // If the links to the Arma tasks were lost, replace the tasks instead of adding second ones.
    if (isNil "RPG_clientTaskObjects") exitWith {};
    private _lostTasks = (keys RPG_clientTaskObjects) select {
        isNull ((RPG_clientTaskObjects get _x) param [0, taskNull])
    };
    if (_lostTasks isEqualTo []) exitWith {};
    private _titles = _lostTasks apply {((RPG_clientTaskObjects get _x) select 1) param [0, ""]};
    {
        if (((taskDescription _x) param [1, ""]) in _titles) then {player removeSimpleTask _x};
    } forEach (simpleTasks player);
    {RPG_clientTaskObjects deleteAt _x} forEach _lostTasks;
    [true] call RPG_fnc_syncTaskPresentation;
};
