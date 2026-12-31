// Server: makes a home the property of all players, without payment. Used by the purchase and by quest rewards.
//   ["home_b"] call RPG_fnc_giveHome
params ["_homeId"];

if (!isServer) exitWith {};

RPG_ownedHomes set [_homeId, true];

private _logic = RPG_homeLogicObjects get _homeId;
[_logic] remoteExecCall ["RPG_fnc_removeHomeScrollAction", 0, true];
private _rgb = RPG_homeOwnedSphereColor;
(_logic getVariable "RPG_homeSphere") setObjectTextureGlobal [
    0,
    format ["#(argb,8,8,3)color(%1,%2,%3,1,co)", _rgb select 0, _rgb select 1, _rgb select 2]
];

[_homeId] call RPG_fnc_refreshHomeMarkers;
[] call RPG_fnc_refreshHomeTerminals;
[] call RPG_fnc_markCampaignDirty;
