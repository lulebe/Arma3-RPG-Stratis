params [["_characterId", ""], ["_amount", 0]];

if (!isServer) exitWith {[false, "Experience can only be awarded by the server."]};
if (_characterId isEqualTo "" || {_amount <= 0}) exitWith {
    [false, "A character and positive XP amount are required."]
};
if !((floor _amount) isEqualTo _amount) exitWith {
    [false, "XP must be a whole number."]
};

private _record = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
private _xp = ([_record, "xp", 0] call RPG_fnc_characterRecordGet) + _amount;
private _level = [_record, "level", 1] call RPG_fnc_characterRecordGet;
private _skillPoints = [_record, "skillPoints", 0] call RPG_fnc_characterRecordGet;
while {_level < RPG_maxCharacterLevel && {_xp >= (_level * RPG_xpPerLevel)}} do {
    _level = _level + 1;
    _skillPoints = _skillPoints + 1;
};

[_record, "xp", _xp] call RPG_fnc_characterRecordSet;
[_record, "level", _level] call RPG_fnc_characterRecordSet;
[_record, "skillPoints", _skillPoints] call RPG_fnc_characterRecordSet;
RPG_characterStates set [_characterId, _record];

diag_log format ["[RPG] Awarded %1 XP to character '%2' (level %3).", _amount, _characterId, _level];
[_characterId] call RPG_fnc_markCampaignDirty;
[true, format ["Awarded %1 XP.", _amount]]
