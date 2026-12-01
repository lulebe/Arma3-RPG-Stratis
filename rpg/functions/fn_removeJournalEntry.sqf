params [["_entryId", "", [""]]];

if (!isServer) exitWith {[false, "Journal entries can only be changed by the server."]};
if (_entryId isEqualTo "") exitWith {[false, "A journal entry id is required."]};
if (isNil {RPG_journalEntries get _entryId}) exitWith {
    [false, format ["Journal entry '%1' does not exist.", _entryId]]
};

RPG_journalEntries deleteAt _entryId;
[] call RPG_fnc_markCampaignDirty;
[true, _entryId]
