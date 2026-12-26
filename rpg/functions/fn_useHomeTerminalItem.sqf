// Client: equips, buys or spawns the selected home terminal item.
private _terminal = uiNamespace getVariable ["RPG_homeTerminal", objNull];
private _className = uiNamespace getVariable ["RPG_homeTerminalItem", ""];
if (isNull _terminal || {_className isEqualTo ""}) exitWith {};
if (!alive player || {player getVariable ["RPG_isDowned", false]}) exitWith {closeDialog 0};

switch (_terminal getVariable ["RPG_homeTerminalType", ""]) do {
    case "vehicles": {[_terminal, _className, player] remoteExecCall ["RPG_fnc_requestHomeVehicle", 2]};
    case "gear": {[[_className] call RPG_fnc_equipHomeGear] call RPG_fnc_homeTerminalResult};
    case "ammo": {[_terminal, _className, player] remoteExecCall ["RPG_fnc_requestHomeAmmo", 2]};
};
