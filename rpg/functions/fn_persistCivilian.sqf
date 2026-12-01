// Server: makes an ambient civilian permanent. It stops wandering, loses its
// quest marker, is no longer despawned or counted against the ambient limit, and
// is recreated at the same spot after a save/load. Call it when a player accepts
// a quest from the civilian (to be wired into the conversation system).
params [["_civilian", objNull, [objNull]]];

if (!isServer || {isNull _civilian} || {!alive _civilian}) exitWith { false };
if (!(_civilian getVariable ["RPG_ambientCivilian", false])) exitWith { false };
if (_civilian getVariable ["RPG_civilianPersistent", false]) exitWith { true };

RPG_civilians = RPG_civilians - [_civilian];
_civilian setVariable ["RPG_civilianWander", false];
_civilian setVariable ["RPG_civilianMoving", false];
_civilian setVariable ["RPG_civilianPersistent", true, true];
_civilian setVariable ["RPG_civilianOffersQuest", false, true];
doStop _civilian;
[_civilian] call RPG_fnc_removeQuestMarker;

private _key = "";
while {_key isEqualTo "" || {_key in RPG_worldEntityStates}} do {
    _key = format ["civilian:%1", floor random 1e9];
};
_civilian setVariable ["RPG_civilianKey", _key];
RPG_worldEntityStates set [
    _key,
    [typeOf _civilian, getPosATL _civilian, getDir _civilian]
];
[] call RPG_fnc_markCampaignDirty;
true
