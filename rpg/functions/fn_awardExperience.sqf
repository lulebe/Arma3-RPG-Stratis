params [
    ["_characterId", "", [""]],
    ["_amount", 0, [0]],
    ["_transactionId", "", [""]]
];

if (!isServer) exitWith {[false, "Experience can only be awarded by the server."]};
if (_characterId isEqualTo "" || {_transactionId isEqualTo ""} || {_amount <= 0}) exitWith {
    [false, "A character, positive XP amount, and transaction id are required."]
};
if !((floor _amount) isEqualTo _amount) exitWith {
    [false, "XP must be a whole number."]
};
if !(isNil {RPG_transactionIds get _transactionId}) exitWith {
    [false, "This XP transaction was already applied."]
};

private _record = RPG_characterStates getOrDefault [_characterId, [0, 1, 0, 0, [], [], []]];
private _xp = (_record select 0) + _amount;
private _level = _record select 1;
private _skillPoints = _record select 2;
while {_level < RPG_maxCharacterLevel && {_xp >= (_level * RPG_xpPerLevel)}} do {
    _level = _level + 1;
    _skillPoints = _skillPoints + 1;
};

_record set [0, _xp];
_record set [1, _level];
_record set [2, _skillPoints];
RPG_characterStates set [_characterId, _record];
RPG_transactionIds set [_transactionId, true];

diag_log format ["[RPG] Awarded %1 XP to character '%2' (level %3).", _amount, _characterId, _level];
[_characterId] call RPG_fnc_markCampaignDirty;
[true, format ["Awarded %1 XP.", _amount]]
