// Server: shows or removes terminal interactions based on home ownership.
if (!isServer) exitWith {};

RPG_homeTerminals = RPG_homeTerminals select {!isNull _x};
{
    private _terminal = _x;
    private _homeId = _terminal getVariable ["RPG_homeTerminalId", ""];
    private _terminalType = _terminal getVariable ["RPG_homeTerminalType", ""];
    private _owned = RPG_ownedHomes getOrDefault [_homeId, false];

    private _label = switch (_terminalType) do {
        case "vehicles": {"Use vehicle terminal"};
        case "gear": {"Use gear terminal"};
        case "ammo": {"Buy ammunition"};
        default {"Use home terminal"};
    };

    if (_owned) then {
        [_terminal, "home_terminal", _label, {
            params ["_terminal", "_player", "_args"];
            _args params ["_homeId", "_terminalType"];
            private _name = switch (_terminalType) do {
                case "vehicles": {"Vehicle"};
                case "gear": {"Gear"};
                case "ammo": {"Ammunition"};
                default {"Home"};
            };
            private _message = format ["%1 terminal ready. The terminal interface will be added in the next iteration.", _name];
            [_message] remoteExecCall ["RPG_fnc_homeTerminalResult", _player];
        }, [_homeId, _terminalType]] call RPG_fnc_addInteractionOption;
    } else {
        [_terminal, "home_terminal"] call RPG_fnc_removeInteractionOption;
    };
} forEach RPG_homeTerminals;
