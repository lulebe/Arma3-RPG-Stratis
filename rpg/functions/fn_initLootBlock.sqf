// Client: keeps players from taking the gear of dead people, so that they have to use the merchants.
// Runs at the start and after loading a savegame. Only reacts to key presses, so it costs nothing in between.
if (!hasInterface) exitWith {};

if !(player getVariable ["RPG_lootHandlerAdded", false]) then {
    player setVariable ["RPG_lootHandlerAdded", true];
    // Returning true keeps the inventory closed.
    player addEventHandler ["InventoryOpened", {
        params ["", "_container", "_secondaryContainer"];
        [_container, _secondaryContainer] call RPG_fnc_denyLooting
    }];
};

// The action menu can take a dropped weapon without the inventory. "User" actions come from scripts.
inGameUISetEventHandler ["Action", "
    params ['_target', '', '', '_action'];
    _action isNotEqualTo 'User' && {[_target] call RPG_fnc_denyLooting}
"];
