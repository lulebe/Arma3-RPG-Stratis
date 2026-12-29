// Client: shows the selected page of the Campaign Hub and fills it from the synced campaign state.
if (!hasInterface) exitWith {};
private _display = uiNamespace getVariable ["RPG_display", displayNull];
if (isNull _display) exitWith {};

private _page = uiNamespace getVariable ["RPG_selectedPage", "overview"];
// [page, title, idc ranges of its controls]. The level and number cards 8500-8529 are on two pages.
private _pages = [
    ["overview", "OVERVIEW", [[8100, 8179], [8500, 8529], [8530, 8559]]],
    ["quests", "OPERATIONS", [[8600, 8629]]],
    ["character", "CHARACTER", [[8500, 8529], [8630, 8659]]],
    ["factions", "FACTIONS", [[8660, 8689]]],
    ["journal", "JOURNAL", [[8690, 8719]]],
    ["money", "MONEY", [[8720, 8749]]]
];
private _pageIndex = _pages findIf {(_x select 0) isEqualTo _page};
private _setRanges = {
    params ["_ranges", "_visible"];
    {
        for "_idc" from (_x select 0) to (_x select 1) do {
            (_display displayCtrl _idc) ctrlShow _visible;
        };
    } forEach _ranges;
};
{
    if (_forEachIndex isNotEqualTo _pageIndex) then {[_x select 2, false] call _setRanges};
    private _isSelected = _forEachIndex isEqualTo _pageIndex;
    (_display displayCtrl (8410 + _forEachIndex)) ctrlSetBackgroundColor ([[0, 0, 0, 0], [0.95, 0.68, 0.27, 0.16]] select _isSelected);
    (_display displayCtrl (8420 + _forEachIndex)) ctrlShow _isSelected;
    private _color = [[0.62, 0.7, 0.62, 1], [0.98, 0.9, 0.7, 1]] select _isSelected;
    (_display displayCtrl (8430 + _forEachIndex)) ctrlSetTextColor _color;
    (_display displayCtrl (8440 + _forEachIndex)) ctrlSetTextColor _color;
} forEach _pages;
[(_pages select _pageIndex) select 2, true] call _setRanges;
(_display displayCtrl 8460) ctrlSetText format ["rpg\ui\images\page_%1_ca.paa", _page];
(_display displayCtrl 8461) ctrlSetText ((_pages select _pageIndex) select 1);

private _character = missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew];
private _stateReceived = missionNamespace getVariable ["RPG_clientStateReceived", false];
private _waitingText = "Waiting for the server...";

if (_page in ["overview", "character"]) then {
    private _level = [_character, "level", 1] call RPG_fnc_characterRecordGet;
    private _xp = [_character, "xp", 0] call RPG_fnc_characterRecordGet;
    private _xpForNextLevel = _level * RPG_xpPerLevel;
    private _progress = 1 - ((_xpForNextLevel - _xp) / RPG_xpPerLevel);
    (_display displayCtrl 8504) ctrlSetText (name player);
    (_display displayCtrl 8506) progressSetPosition (if (_stateReceived) then {_progress max 0 min 1} else {0});
    {
        _x params ["_idc", "_text"];
        (_display displayCtrl _idc) ctrlSetText (if (_stateReceived) then {_text} else {"--"});
    } forEach [
        [8503, str _level],
        [8507, format ["%1 XP", _xp toFixed 0]],
        [8508, format ["%1 TO LEVEL %2", (_xpForNextLevel - _xp) toFixed 0, _level + 1]],
        [8513, ([_character, "money", 0] call RPG_fnc_characterRecordGet) toFixed 0],
        [8518, str ([_character, "skillPoints", 0] call RPG_fnc_characterRecordGet)],
        [8523, str (missionNamespace getVariable ["RPG_clientCampaignProgress", 0])]
    ];
};

// Rows for RPG_fnc_fillHubList: [text, record ID, icon, icon colour].
private _makeQuestRows = {
    private _rows = [];
    {
        private _state = _x;
        private _ids = (keys RPG_clientQuestStates) select {(RPG_clientQuestStates get _x) isEqualTo _state};
        _ids sort true;
        ([_state] call RPG_fnc_getQuestStateStyle) params ["_icon", "_color"];
        {
            private _questId = _x;
            private _index = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
            private _name = if (_index < 0) then {_questId} else {(RPG_questDefinitions select _index) select 1};
            _rows pushBack [_name, _questId, _icon, _color];
        } forEach _ids;
    } forEach ["active", "available", "completed", "failed", "canceled"];
    _rows
};
private _makeTaskRows = {
    private _rows = [];
    {
        private _state = _x;
        private _ids = (keys RPG_clientTaskRecords) select {((RPG_clientTaskRecords get _x) select 2) isEqualTo _state};
        _ids sort true;
        ([_state] call RPG_fnc_getQuestStateStyle) params ["_icon", "_color"];
        {
            _rows pushBack [(RPG_clientTaskRecords get _x) select 0, _x, _icon, _color];
        } forEach _ids;
    } forEach ["assigned", "succeeded", "failed", "canceled"];
    _rows
};
private _makeFactionRows = {
    private _factionIds = keys RPG_clientFactionReputation;
    _factionIds sort true;
    _factionIds apply {
        ([RPG_clientFactionReputation get _x] call RPG_fnc_getFactionStanding) params ["_standing", "_color"];
        private _name = (toUpper (_x select [0, 1])) + (_x select [1, count _x]);
        [format ["%1: %2", _name, _standing], _x, "rpg\ui\images\page_factions_ca.paa", _color]
    }
};

switch (_page) do {
    case "overview": {
        private _trained = {([_x select 0] call RPG_fnc_getSkillRank) > 0} count RPG_skillDefinitions;
        (_display displayCtrl 8533) ctrlSetText (if (_stateReceived) then {
            format ["%1 OF %2 TRAINED", _trained, count RPG_skillDefinitions]
        } else {
            _waitingText
        });
        // The dialog has 12 places for skills. Any more are only on the character page.
        for "_slot" from 0 to 11 do {
            private _controls = [8100, 8120, 8140, 8160] apply {_display displayCtrl (_x + _slot)};
            _controls params ["_panel", "_icon", "_name", "_pips"];
            if (_slot < count RPG_skillDefinitions) then {
                (RPG_skillDefinitions select _slot) params ["_skillId", "_maxRank"];
                private _rank = [_skillId] call RPG_fnc_getSkillRank;
                private _isTrained = _rank > 0;
                _panel ctrlSetBackgroundColor ([[0.02, 0.035, 0.035, 0.6], [0.2, 0.29, 0.2, 0.9]] select _isTrained);
                _icon ctrlSetText (RPG_skillIcons getOrDefault [_skillId, "rpg\ui\images\skill_other_ca.paa"]);
                _icon ctrlSetTextColor ([[0.42, 0.48, 0.44, 1], [0.95, 0.68, 0.27, 1]] select _isTrained);
                _name ctrlSetText (RPG_skillNames getOrDefault [_skillId, _skillId]);
                _name ctrlSetTextColor ([[0.55, 0.62, 0.57, 1], [0.98, 0.96, 0.83, 1]] select _isTrained);
                _pips ctrlSetStructuredText ([_rank, _maxRank] call RPG_fnc_getSkillPips);
            } else {
                {_x ctrlShow false} forEach _controls;
            };
        };

        private _worldRows = [];
        if (_stateReceived) then {
            private _ownedHomes = {RPG_clientOwnedHomes getOrDefault [_x, false]} count (keys RPG_clientHomes);
            _worldRows = [
                [
                    format ["Homes: %1 of %2", _ownedHomes, count RPG_clientHomes], "",
                    "rpg\ui\images\home_ca.paa", [0.45, 0.72, 0.92, 1]
                ],
                [
                    format ["Field notes: %1", count RPG_clientJournalEntries], "journal",
                    "rpg\ui\images\page_journal_ca.paa", [0.95, 0.68, 0.27, 1]
                ]
            ];
            {
                _x set [1, "factions"];
                _worldRows pushBack _x;
            } forEach (call _makeFactionRows);
        };
        [8550, call _makeQuestRows, ["No operations yet", _waitingText] select !_stateReceived] call RPG_fnc_fillHubList;
        [8551, call _makeTaskRows, ["No objectives", _waitingText] select !_stateReceived] call RPG_fnc_fillHubList;
        [8552, _worldRows, _waitingText] call RPG_fnc_fillHubList;
    };
    case "quests": {
        [8623, call _makeTaskRows, "No objectives"] call RPG_fnc_fillHubList;
        private _questId = missionNamespace getVariable ["RPG_selectedQuestId", ""];
        private _row = [8620, call _makeQuestRows, "No operations yet", _questId] call RPG_fnc_fillHubList;
        ["quest", [_display displayCtrl 8620, _row]] call RPG_fnc_selectRpgRecord;
    };
    case "character": {
        private _list = _display displayCtrl 8650;
        private _rows = RPG_skillDefinitions apply {
            _x params ["_skillId", "_maxRank"];
            private _rank = [_skillId] call RPG_fnc_getSkillRank;
            [
                format ["%1  (%2/%3)", RPG_skillNames getOrDefault [_skillId, _skillId], _rank, _maxRank],
                _skillId,
                RPG_skillIcons getOrDefault [_skillId, "rpg\ui\images\skill_other_ca.paa"],
                [[0.42, 0.48, 0.44, 1], [0.95, 0.68, 0.27, 1]] select (_rank > 0)
            ]
        };
        private _row = [8650, _rows, "No skills", _list lbData (lbCurSel _list)] call RPG_fnc_fillHubList;
        ["skill", [_list, _row]] call RPG_fnc_selectRpgRecord;
    };
    case "factions": {
        private _list = _display displayCtrl 8680;
        private _row = [
            8680, call _makeFactionRows, "No factions met yet", _list lbData (lbCurSel _list)
        ] call RPG_fnc_fillHubList;
        ["faction", [_list, _row]] call RPG_fnc_selectRpgRecord;
    };
    case "journal": {
        private _list = _display displayCtrl 8710;
        private _entryIds = keys RPG_clientJournalEntries;
        _entryIds sort true;
        private _rows = _entryIds apply {
            [(RPG_clientJournalEntries get _x) select 0, _x, "rpg\ui\images\page_journal_ca.paa", [0.95, 0.68, 0.27, 1]]
        };
        private _row = [8710, _rows, "No field notes yet", _list lbData (lbCurSel _list)] call RPG_fnc_fillHubList;
        ["journal", [_list, _row]] call RPG_fnc_selectRpgRecord;
    };
    case "money": {
        private _list = _display displayCtrl 8740;
        private _selectedRecipient = _list lbData (lbCurSel _list);
        private _rows = [];
        {
            private _recipientId = [_x] call RPG_fnc_getCharacterId;
            if (_x isNotEqualTo player && {_recipientId isNotEqualTo ""}) then {
                _rows pushBack [name _x, _recipientId, "rpg\ui\images\page_character_ca.paa", [0.45, 0.72, 0.92, 1]];
            };
        } forEach allPlayers;
        // Only the player's own choice is restored, so money never goes to someone they did not pick.
        private _row = [8740, _rows, "No other players online", _selectedRecipient, false] call RPG_fnc_fillHubList;
        ["recipient", [_list, _row]] call RPG_fnc_selectRpgRecord;
        (_display displayCtrl 8728) ctrlSetText (if (_stateReceived) then {
            format ["%1 CR", ([_character, "money", 0] call RPG_fnc_characterRecordGet) toFixed 0]
        } else {
            "-- CR"
        });
        (_display displayCtrl 8742) ctrlEnable (_stateReceived && {_rows isNotEqualTo []});
    };
};
