params [
    ["_entryId", "", [""]],
    ["_title", "", [""]],
    ["_text", "", [""]],
    ["_scope", "campaign", [""]],
    ["_ownerId", "", [""]]
];

if (!isServer) exitWith {[false, "Journal entries can only be added by the server."]};
if (_entryId isEqualTo "" || {_title isEqualTo ""}) exitWith {
    [false, "An entry id and title are required."]
};
if !(_scope in ["campaign", "character"]) exitWith {
    [false, format ["Invalid journal scope '%1'.", _scope]]
};
if (_scope isEqualTo "character" && {_ownerId isEqualTo ""}) exitWith {
    [false, "Character-scoped entries require an owner id."]
};

RPG_journalEntries set [_entryId, [_title, _text, _scope, _ownerId]];
[] call RPG_fnc_markCampaignDirty;
[true, _entryId]
