// Server: attaches the generic floating interaction sphere above an object.
params [["_target", objNull], ["_height", 0.55]];

if (!isServer || {isNull _target}) exitWith { objNull };

private _existing = _target getVariable ["RPG_interactionMarker", objNull];
if (!isNull _existing) exitWith {
    [_target] call RPG_fnc_colorInteractionMarker;
    _existing
};

private _sphere = createVehicle ["Sign_Sphere25cm_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_sphere enableSimulationGlobal false;
if (_target isKindOf "Man") then {
    _sphere attachTo [_target, [0, 0, _height], "head"];
} else {
    _sphere attachTo [_target, [0, 0, _height + 1]];
};
_target setVariable ["RPG_interactionMarker", _sphere];
[_target] call RPG_fnc_colorInteractionMarker;
_sphere
