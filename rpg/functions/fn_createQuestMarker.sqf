// Attaches a floating quest-available sphere above an object. Server only.
// Use it for any quest source (NPCs, documents, props). Returns the sphere.
params [["_target", objNull, [objNull]], ["_height", 0.55, [0]]];

if (!isServer || {isNull _target}) exitWith { objNull };

private _existing = _target getVariable ["RPG_questMarker", objNull];
if (!isNull _existing) exitWith { _existing };

private _sphere = createVehicle ["Sign_Sphere25cm_F", [0, 0, 0], [], 0, "CAN_COLLIDE"];
private _rgb = RPG_questMarkerColor;
_sphere setObjectTextureGlobal [
    0,
    format ["#(argb,8,8,3)color(%1,%2,%3,1,co)", _rgb select 0, _rgb select 1, _rgb select 2]
];
_sphere enableSimulationGlobal false;
if (_target isKindOf "Man") then {
    _sphere attachTo [_target, [0, 0, _height], "head"];
} else {
    _sphere attachTo [_target, [0, 0, _height + 1]];
};
_target setVariable ["RPG_questMarker", _sphere];
_sphere
