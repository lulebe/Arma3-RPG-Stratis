// Server: registers a purchasable home from one Eden Game Logic.
// [this, "home_alpha", "Mountain Home", 5000,
//  "mountain_vehicles", "mountain_gear", "mountain_ammo"]
// call RPG_fnc_registerHome
params [
    ["_logic", objNull],
    ["_homeId", ""],
    ["_name", "Home"],
    ["_price", 0],
    ["_vehicleTerminalName", ""],
    ["_gearTerminalName", ""],
    ["_ammoTerminalName", ""]
];

if (!isServer || {isNull _logic}) exitWith {[false, "A home Game Logic is required."]};
if (isNil "RPG_homes" || {isNil "RPG_ownedHomes"}) exitWith {
    [_logic, _homeId, _name, _price, _vehicleTerminalName, _gearTerminalName, _ammoTerminalName] spawn {
        params ["_logic", "_homeId", "_name", "_price", "_vehicleTerminalName", "_gearTerminalName", "_ammoTerminalName"];
        private _deadline = diag_tickTime + 30;
        waitUntil {
            sleep 0.1;
            isNull _logic ||
            {!isNil "RPG_homes" && {!isNil "RPG_ownedHomes"}} ||
            {diag_tickTime >= _deadline}
        };
        if (isNull _logic) exitWith {};
        if (isNil "RPG_homes" || {isNil "RPG_ownedHomes"}) exitWith {
            diag_log "[RPG] Home registration timed out waiting for home systems.";
        };
        [_logic, _homeId, _name, _price, _vehicleTerminalName, _gearTerminalName, _ammoTerminalName]
            call RPG_fnc_registerHome;
    };
    [true, "Home registration deferred."]
};
if (_homeId isEqualTo "") exitWith {[false, "A home ID is required."]};
if (_price < 0) exitWith {[false, "A home price cannot be negative."]};

if (_vehicleTerminalName isEqualTo "") then {_vehicleTerminalName = format ["%1_vehicles", _homeId]};
if (_gearTerminalName isEqualTo "") then {_gearTerminalName = format ["%1_gear", _homeId]};
if (_ammoTerminalName isEqualTo "") then {_ammoTerminalName = format ["%1_ammo", _homeId]};

private _position = getPosATL _logic;
RPG_homes set [_homeId, [_homeId, _name, _position, _price, _vehicleTerminalName, _gearTerminalName, _ammoTerminalName]];
RPG_homeLogicObjects set [_homeId, _logic];
_logic setVariable ["RPG_homeId", _homeId, true];
_logic setVariable ["RPG_homeName", _name, true];
_logic setVariable ["RPG_homePrice", _price, true];

private _owned = RPG_ownedHomes getOrDefault [_homeId, false];

if (!_owned) then {
    private _sphere = createVehicle ["Sign_Sphere200cm_F", _position, [], 0, "CAN_COLLIDE"];
    _sphere setPosATL [_position select 0, _position select 1, (_position select 2) + 8];
    private _rgb = RPG_homeSphereColor;
    _sphere setObjectTextureGlobal [
        0,
        format ["#(argb,8,8,3)color(%1,%2,%3,1,co)", _rgb select 0, _rgb select 1, _rgb select 2]
    ];
    _sphere allowDamage false;
    _sphere enableSimulationGlobal false;
    _logic setVariable ["RPG_homeSphere", _sphere, true];
    _sphere attachTo [_logic, [0, 0, 8]];

    [_logic] remoteExecCall ["RPG_fnc_addHomeScrollAction", 0, true];
} else {
    private _sphere = _logic getVariable ["RPG_homeSphere", objNull];
    if (isNull _sphere) then {
        private _position = getPosATL _logic;
        _sphere = createVehicle ["Sign_Sphere200cm_F", _position, [], 0, "CAN_COLLIDE"];
        _sphere setPosATL [_position select 0, _position select 1, (_position select 2) + 8];
        private _rgb = RPG_homeOwnedSphereColor;
        _sphere setObjectTextureGlobal [
            0,
            format ["#(argb,8,8,3)color(%1,%2,%3,1,co)", _rgb select 0, _rgb select 1, _rgb select 2]
        ];
        _sphere allowDamage false;
        _sphere enableSimulationGlobal false;
        _logic setVariable ["RPG_homeSphere", _sphere, true];
        _sphere attachTo [_logic, [0, 0, 8]];
    } else {
        private _rgb = RPG_homeOwnedSphereColor;
        _sphere setObjectTextureGlobal [
            0,
            format ["#(argb,8,8,3)color(%1,%2,%3,1,co)", _rgb select 0, _rgb select 1, _rgb select 2]
        ];
    };
};

[] call RPG_fnc_refreshHomeTerminals;
[] call RPG_fnc_refreshHomeMarkers;
[true, _homeId]
