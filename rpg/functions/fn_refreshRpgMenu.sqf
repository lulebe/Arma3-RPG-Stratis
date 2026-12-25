if (!hasInterface) exitWith {};
private _display = uiNamespace getVariable ["RPG_display", displayNull];
if (isNull _display) exitWith {};

private _page = uiNamespace getVariable ["RPG_selectedPage", "overview"];
private _pageControls = [
    ["overview", [8500, 8501, 8502, 8503, 8504, 8505, 8506, 8510, 8511, 8512, 8513, 8514, 8520, 8521, 8522, 8523, 8524, 8530, 8531, 8532, 8533, 8590, 8591, 8592, 8593, 8594]],
    ["quests", [8550, 8551, 8552, 8553, 8554, 8555, 8556, 8557, 8595, 8596, 8600, 8601, 8602]],
    ["character", [8500, 8501, 8502, 8503, 8504, 8510, 8511, 8512, 8513, 8514, 8520, 8521, 8522, 8523, 8524, 8560, 8561, 8562, 8563, 8564, 8565, 8566, 8567, 8590, 8591, 8592, 8593, 8594, 8597, 8598, 8599]],
    ["factions", [8570, 8571, 8572, 8573, 8574, 8575]],
    ["journal", [8580, 8581, 8582, 8583, 8584, 8585]]
];
{
    private _visible = (_x select 0) isEqualTo _page;
    {
        (_display displayCtrl _x) ctrlShow _visible;
    } forEach (_x select 1);
} forEach _pageControls;

private _buttonPages = [
    [8470, "overview"],
    [8471, "quests"],
    [8472, "character"],
    [8473, "factions"],
    [8474, "journal"]
];
{
    private _button = _display displayCtrl (_x select 0);
    private _color = if ((_x select 1) isEqualTo _page) then {
        [0.2, 0.29, 0.22, 1]
    } else {
        [0.1, 0.14, 0.13, 0.94]
    };
    _button ctrlSetBackgroundColor _color;
} forEach _buttonPages;

private _character = missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew];
private _characterId = missionNamespace getVariable ["RPG_clientCharacterId", ""];
private _progress = missionNamespace getVariable ["RPG_clientCampaignProgress", 0];
private _stateReceived = missionNamespace getVariable ["RPG_clientStateReceived", false];
private _activeQuestIds = (keys RPG_clientQuestStates) select {
    (RPG_clientQuestStates get _x) isEqualTo "active"
};
private _activeCount = count _activeQuestIds;
private _skillRanks = [_character, "skills", []] call RPG_fnc_characterRecordGet;
private _trainedSkillCount = {(_x param [1, 0]) > 0} count _skillRanks;

private _statLabels = [];
private _statValues = [];
switch (_page) do {
    case "character": {
        _statLabels = ["LEVEL", "TOTAL XP", "SKILL POINTS", "CREDITS", "SKILLS"];
        _statValues = [
            str ([_character, "level", 1] call RPG_fnc_characterRecordGet),
            str ([_character, "xp", 0] call RPG_fnc_characterRecordGet),
            str ([_character, "skillPoints", 0] call RPG_fnc_characterRecordGet),
            str ([_character, "money", 0] call RPG_fnc_characterRecordGet),
            str _trainedSkillCount
        ];
        (_display displayCtrl 8480) ctrlSetText "CHARACTER PROFILE";
        (_display displayCtrl 8461) ctrlSetText format ["%1  /  PERSONNEL RECORD", if (_characterId isEqualTo "") then {"UNASSIGNED"} else {toUpper _characterId}];
    };
    default {
        _statLabels = ["CAMPAIGN", "OPERATIONS", "LEVEL", "SKILL PTS", "CREDITS"];
        _statValues = [
            str _progress,
            str _activeCount,
            str ([_character, "level", 1] call RPG_fnc_characterRecordGet),
            str ([_character, "skillPoints", 0] call RPG_fnc_characterRecordGet),
            str ([_character, "money", 0] call RPG_fnc_characterRecordGet)
        ];
        (_display displayCtrl 8480) ctrlSetText "CAMPAIGN OVERVIEW";
        (_display displayCtrl 8461) ctrlSetText "COMMAND OVERVIEW  /  SERVER SYNCHRONIZED";
    };
};
for "_index" from 0 to 4 do {
    (_display displayCtrl (8510 + _index)) ctrlSetText (_statLabels select _index);
    (_display displayCtrl (8520 + _index)) ctrlSetText (if (_stateReceived) then {_statValues select _index} else {"--"});
};

private _level = [_character, "level", 1] call RPG_fnc_characterRecordGet;
private _xp = [_character, "xp", 0] call RPG_fnc_characterRecordGet;
private _xpForCurrentLevel = (_level - 1) * RPG_xpPerLevel;
private _xpForNextLevel = _level * RPG_xpPerLevel;
private _xpProgress = if (_level >= RPG_maxCharacterLevel) then {
    1
} else {
    ((_xp - _xpForCurrentLevel) / RPG_xpPerLevel) max 0 min 1
};
(_display displayCtrl 8566) ctrlSetText (if (!_stateReceived) then {
    "SYNCHRONIZING CHARACTER DATA"
} else {
    if (_level >= RPG_maxCharacterLevel) then {
        format ["MAXIMUM LEVEL  /  %1 XP TOTAL", _xp]
    } else {
        format ["NEXT LEVEL  /  %1 OF %2 XP", _xp - _xpForCurrentLevel, RPG_xpPerLevel]
    }
});
(_display displayCtrl 8567) progressSetPosition (if (_stateReceived) then {_xpProgress} else {0});

if (_page isEqualTo "quests") then {
    (_display displayCtrl 8480) ctrlSetText "OPERATIONS & OBJECTIVES";
    (_display displayCtrl 8461) ctrlSetText "MISSION STATUS  /  SHARED CAMPAIGN";
};
if (_page isEqualTo "factions") then {
    (_display displayCtrl 8480) ctrlSetText "FACTION RELATIONS";
    (_display displayCtrl 8461) ctrlSetText "CAMPAIGN-WIDE STANDINGS";
};
if (_page isEqualTo "journal") then {
    (_display displayCtrl 8480) ctrlSetText "FIELD JOURNAL";
    (_display displayCtrl 8461) ctrlSetText "INTELLIGENCE  /  CAMPAIGN RECORD";
};

private _questIds = keys RPG_clientQuestStates;
_questIds sort true;
private _questLists = [8532, 8554];
{
    private _list = _display displayCtrl _x;
    lbClear _list;
    {
        private _questId = _x;
        private _state = RPG_clientQuestStates get _questId;
        private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
        private _name = if (_definitionIndex < 0) then {
            _questId
        } else {
            (RPG_questDefinitions select _definitionIndex) select 1
        };
        private _row = _list lbAdd format ["%1  /  %2", toUpper _state, _name];
        _list lbSetData [_row, _questId];
    } forEach _questIds;
    if (_questIds isEqualTo []) then {
        _list lbAdd "No operations available";
        ["quest", [_list, -1], 8555] call RPG_fnc_selectRpgRecord;
    } else {
        _list lbSetCurSel 0;
    };
} forEach _questLists;

private _taskIds = keys RPG_clientTaskRecords;
_taskIds sort true;
private _taskLists = [8533, 8556];
{
    private _list = _display displayCtrl _x;
    lbClear _list;
    {
        private _taskId = _x;
        private _record = RPG_clientTaskRecords get _taskId;
        private _row = _list lbAdd format ["%1  /  %2", toUpper (_record select 2), _record select 0];
        _list lbSetData [_row, _taskId];
    } forEach _taskIds;
    if (_taskIds isEqualTo []) then {
        _list lbAdd "No active objectives";
    };
} forEach _taskLists;

private _skillList = _display displayCtrl 8563;
lbClear _skillList;
{
    _x params ["_skillId", "_maxRank", "_prerequisites"];
    private _rankIndex = _skillRanks findIf {(_x select 0) isEqualTo _skillId};
    private _rank = if (_rankIndex < 0) then {0} else {(_skillRanks select _rankIndex) select 1};
    private _skillName = RPG_skillNames getOrDefault [_skillId, _skillId];
    private _row = _skillList lbAdd format ["%1   /   %2 of %3", _skillName, _rank, _maxRank];
    _skillList lbSetData [_row, _skillId];
} forEach RPG_skillDefinitions;
if ((count RPG_skillDefinitions) > 0) then {
    _skillList lbSetCurSel 0;
    ["skill", [_skillList, 0], 8565] call RPG_fnc_selectRpgRecord;
} else {
    ["skill", [_skillList, -1], 8565] call RPG_fnc_selectRpgRecord;
};

private _factionIds = keys RPG_clientFactionReputation;
_factionIds sort true;
private _factionList = _display displayCtrl 8573;
lbClear _factionList;
{
    private _factionId = _x;
    private _row = _factionList lbAdd format ["%1  /  %2", toUpper _factionId, RPG_clientFactionReputation get _factionId];
    _factionList lbSetData [_row, _factionId];
} forEach _factionIds;
if (_factionIds isEqualTo []) then {
    _factionList lbAdd "No faction contacts recorded";
} else {
    _factionList lbSetCurSel 0;
};

private _journalIds = keys RPG_clientJournalEntries;
_journalIds sort true;
private _journalList = _display displayCtrl 8583;
lbClear _journalList;
{
    private _entryId = _x;
    private _entry = RPG_clientJournalEntries get _entryId;
    private _row = _journalList lbAdd (_entry select 0);
    _journalList lbSetData [_row, _entryId];
} forEach _journalIds;
if (_journalIds isEqualTo []) then {
    _journalList lbAdd "No field notes recorded";
} else {
    _journalList lbSetCurSel 0;
};

if (!_stateReceived) then {
    {
        private _control = _display displayCtrl _x;
        if (!isNull _control) then {
            _control ctrlSetText "WAITING FOR SERVER SYNCHRONIZATION";
        };
    } forEach [8555, 8565];
    {
        (_display displayCtrl _x) ctrlSetStructuredText (
            composeText [text "WAITING FOR SERVER SYNCHRONIZATION"]
        );
    } forEach [8575, 8585];
};
