// Server: stores a player's gear (getUnitLoadout) in their character record and saves the campaign.
// Does not publish the state, because the player's own machine already knows the gear.
params [["_unit", objNull], ["_gear", []]];

if (!isServer) exitWith {};
private _characterId = [_unit] call RPG_fnc_getCharacterId;
if !(_characterId in RPG_characterStates) exitWith {};

[RPG_characterStates get _characterId, "gear", _gear] call RPG_fnc_characterRecordSet;
call RPG_fnc_queueCampaignSave;
