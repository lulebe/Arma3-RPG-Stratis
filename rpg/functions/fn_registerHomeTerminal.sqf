// Server: links a terminal object or bed to one home.
// Explicit: [this, "home_alpha", "vehicles"] call RPG_fnc_registerHomeTerminal
// Convention: [this, "", "vehicles"] where vehicleVarName is home_alpha_vehicles.
params [["_terminal", objNull], ["_homeId", ""], ["_terminalType", ""]];

if (!isServer || {isNull _terminal}) exitWith {[false, "A terminal object is required."]};
if (isNil "RPG_homeTerminals" || {isNil "RPG_ownedHomes"}) exitWith {
    [_terminal, _homeId, _terminalType] spawn {
        params ["_terminal", "_homeId", "_terminalType"];
        private _deadline = diag_tickTime + 30;
        waitUntil {
            sleep 0.1;
            isNull _terminal ||
            {!isNil "RPG_homeTerminals" && {!isNil "RPG_ownedHomes"}} ||
            {diag_tickTime >= _deadline}
        };
        if (isNull _terminal) exitWith {};
        if (isNil "RPG_homeTerminals" || {isNil "RPG_ownedHomes"}) exitWith {
            diag_log "[RPG] Home terminal registration timed out.";
        };
        [_terminal, _homeId, _terminalType] call RPG_fnc_registerHomeTerminal;
    };
    [true, "Home terminal registration deferred."]
};

private _variableName = vehicleVarName _terminal;
if (_homeId isEqualTo "" && {_variableName isNotEqualTo ""}) then {
    private _suffixes = ["_vehicles", "_gear", "_ammo", "_bed"];
    {
        if (_variableName find (format ["%1", _x]) == (count _variableName - count _x)) then {
            _homeId = _variableName select [0, count _variableName - count _x];
        };
    } forEach _suffixes;
};

if (_terminalType isEqualTo "" && {_variableName isNotEqualTo ""}) then {
    if (_variableName find "_bed" >= 0) then {_terminalType = "bed"};
    if (_variableName find "_vehicles" >= 0) then {_terminalType = "vehicles"};
    if (_variableName find "_gear" >= 0) then {_terminalType = "gear"};
    if (_variableName find "_ammo" >= 0) then {_terminalType = "ammo"};
};

if (!(_terminalType in ["vehicles", "gear", "ammo", "bed"])) exitWith {
    [false, "Terminal type must be vehicles, gear, ammo or bed."]
};
if (_homeId isEqualTo "") exitWith {[false, "A home ID is required."]};

_terminal setVariable ["RPG_homeTerminalId", _homeId, true];
_terminal setVariable ["RPG_homeTerminalType", _terminalType, true];
RPG_homeTerminals pushBackUnique _terminal;
[] call RPG_fnc_refreshHomeTerminals;
[true, _homeId]
