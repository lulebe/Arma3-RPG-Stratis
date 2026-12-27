// Server: shows or removes terminal interactions based on home ownership.
if (!isServer) exitWith {};

RPG_homeTerminals = RPG_homeTerminals select {!isNull _x};
{
    private _terminal = _x;
    private _homeId = _terminal getVariable ["RPG_homeTerminalId", ""];
    private _terminalType = _terminal getVariable ["RPG_homeTerminalType", ""];
    private _owned = RPG_ownedHomes getOrDefault [_homeId, false];

    if (_terminalType isEqualTo "bed") then {
        // This runs on every registration, so set each bed up only once.
        if (_owned && {(_terminal getVariable ["RPG_interactions", []]) isEqualTo []}) then {
            _terminal setVariable ["RPG_interactionTitle", "Sleep", true];
            {
                [_terminal, format ["sleep_%1", _x select 0], _x select 1, RPG_fnc_sleepAtHome, _x]
                    call RPG_fnc_addInteractionOption;
            } forEach RPG_sleepOptions;
        };
        continue;
    };

    private _label = switch (_terminalType) do {
        case "vehicles": {"Use vehicle terminal"};
        case "gear": {"Use gear terminal"};
        case "ammo": {"Buy ammunition"};
        default {"Use home terminal"};
    };

    if (_owned) then {
        [_terminal, "home_terminal", _label, {
            params ["_terminal", "_player"];
            [_terminal] remoteExecCall ["RPG_fnc_openHomeTerminal", _player];
        }] call RPG_fnc_addInteractionOption;
    } else {
        [_terminal, "home_terminal"] call RPG_fnc_removeInteractionOption;
    };
} forEach RPG_homeTerminals;
