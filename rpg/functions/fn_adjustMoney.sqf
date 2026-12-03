// Server: directly changes a character's money and publishes/persists it.
params [["_characterId", ""], ["_amount", 0]];

if (!isServer || {_characterId isEqualTo ""} || {_amount isEqualTo 0}) exitWith {0};

private _record = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
private _balance = ([_record, "money", 0] call RPG_fnc_characterRecordGet) + _amount;
if (_balance < 0) exitWith {[_record, "money", 0] call RPG_fnc_characterRecordGet};

[_record, "money", _balance] call RPG_fnc_characterRecordSet;
RPG_characterStates set [_characterId, _record];
[_characterId] call RPG_fnc_markCampaignDirty;
_balance
