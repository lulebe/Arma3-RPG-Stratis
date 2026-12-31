params [["_characterId", ""]];

private _visibleTasks = [];
{
    private _record = RPG_taskRecords get _x;
    private _scope = _record param [4, "campaign"];
    private _ownerId = _record param [5, ""];
    if (_scope isEqualTo "campaign" || {_ownerId isEqualTo _characterId}) then {
        _visibleTasks pushBack [_x, _record];
    };
} forEach (keys RPG_taskRecords);

private _visibleJournal = [];
{
    private _record = RPG_journalEntries get _x;
    private _scope = _record param [2, "campaign"];
    private _ownerId = _record param [3, ""];
    if (_scope isEqualTo "campaign" || {_ownerId isEqualTo _characterId}) then {
        _visibleJournal pushBack [_x, _record];
    };
} forEach (keys RPG_journalEntries);

private _characterRecord = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
_characterRecord = [_characterRecord] call RPG_fnc_characterRecordToArray;

// Catalog items with price 0 are unlocked for every player.
private _startUnlocks = (RPG_merchantCatalog select {(_x select 2) isEqualTo 0}) apply {_x select 0};

[
    RPG_stateSchemaVersion,
    RPG_campaignProgress,
    [RPG_questStates] call RPG_fnc_mapToPairs,
    [RPG_questCheckpoints] call RPG_fnc_mapToPairs,
    _visibleTasks,
    _visibleJournal,
    [RPG_factionReputation] call RPG_fnc_mapToPairs,
    _characterId,
    _characterRecord,
    [RPG_questSpawnSetStates] call RPG_fnc_mapToPairs,
    [RPG_completedQuestIds] call RPG_fnc_mapToPairs,
    _startUnlocks + (RPG_merchantUnlocks getOrDefault [_characterId, []]),
    [RPG_homes] call RPG_fnc_mapToPairs,
    [RPG_ownedHomes] call RPG_fnc_mapToPairs
]
