// Server: makes an ambient civilian persistent for an accepted civilian quest.
// It stops wandering and loses the ambient quest marker. It remains tracked so
// normal distance maintenance can remove it; it is not recreated from saved
// world entity state because civilian quests and their markers are runtime-only.
// Call it when a player accepts a generated civilian quest.
params [["_civilian", objNull, [objNull]]];

if (!isServer || {isNull _civilian} || {!alive _civilian}) exitWith { false };
if (!(_civilian getVariable ["RPG_ambientCivilian", false])) exitWith { false };
if (_civilian getVariable ["RPG_civilianPersistent", false]) exitWith { true };

_civilian setVariable ["RPG_civilianWander", false];
_civilian setVariable ["RPG_civilianMoving", false];
_civilian setVariable ["RPG_civilianPersistent", true, true];
_civilian setVariable ["RPG_civilianOffersQuest", false, true];
doStop _civilian;
[_civilian] call RPG_fnc_removeQuestMarker;

private _oldKey = _civilian getVariable ["RPG_civilianKey", ""];
if (_oldKey isNotEqualTo "") then {RPG_worldEntityStates deleteAt _oldKey};
_civilian setVariable ["RPG_civilianKey", nil];
[] call RPG_fnc_markCampaignDirty;
true
