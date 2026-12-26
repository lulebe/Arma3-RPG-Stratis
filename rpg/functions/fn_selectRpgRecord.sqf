params [["_category", ""], ["_event", []], ["_detailId", -1]];

if (!hasInterface || {count _event < 2}) exitWith {};
private _display = uiNamespace getVariable ["RPG_display", displayNull];
if (isNull _display) exitWith {};

_event params ["_list", "_index"];
private _details = _display displayCtrl _detailId;
private _setTextBlock = {
    params ["_control", "_paragraphs"];
    private _parts = [];
    {
        if (_forEachIndex > 0) then {
            _parts pushBack lineBreak;
        };
        _parts pushBack (text _x);
    } forEach _paragraphs;
    _control ctrlSetStructuredText (composeText _parts);
};
private _clearQuestDetails = {
    params ["_title"];
    _details ctrlSetText _title;
    (_display displayCtrl 8553) ctrlSetText "MISSION BRIEF";
    (_display displayCtrl 8595) ctrlSetBackgroundColor [0.12, 0.16, 0.15, 1];
    (_display displayCtrl 8596) ctrlSetText "";
    (_display displayCtrl 8600) ctrlSetStructuredText (text "");
    (_display displayCtrl 8601) ctrlSetStructuredText (text "");
    (_display displayCtrl 8602) ctrlShow false;
};

if (_index < 0) exitWith {
    switch (_category) do {
        case "skill": {
            _details ctrlSetText "PICK A SKILL";
            (_display displayCtrl 8597) ctrlSetText "";
            (_display displayCtrl 8598) progressSetPosition 0;
            [(_display displayCtrl 8599), ["Choose a skill to see what it does."]] call _setTextBlock;
        };
        case "quest": {
            ["SELECT AN OPERATION"] call _clearQuestDetails;
        };
        case "task": {
            private _questList = _display displayCtrl 8554;
            private _questIndex = lbCurSel _questList;
            if (_questIndex >= 0) then {
                ["quest", [_questList, _questIndex], 8555] call RPG_fnc_selectRpgRecord;
            };
        };
        case "faction": {
            _details ctrlSetStructuredText (composeText [text "Select a faction to review its standing."]);
        };
        case "journal": {
            _details ctrlSetStructuredText (composeText [text "Select an entry to review its details."]);
        };
        default {
            _details ctrlSetText "Select an entry to review its details.";
        };
    };
};

private _key = _list lbData _index;
if (_key isEqualTo "") exitWith {
    switch (_category) do {
        case "skill": {
            _details ctrlSetText "NO SKILLS AVAILABLE";
            (_display displayCtrl 8597) ctrlSetText "";
            (_display displayCtrl 8598) progressSetPosition 0;
            [(_display displayCtrl 8599), ["No training records are available."]] call _setTextBlock;
        };
        case "quest": {
            ["NO OPERATION SELECTED"] call _clearQuestDetails;
        };
        case "task": {
            private _questList = _display displayCtrl 8554;
            private _questIndex = lbCurSel _questList;
            if (_questIndex >= 0) then {
                ["quest", [_questList, _questIndex], 8555] call RPG_fnc_selectRpgRecord;
            };
        };
        case "faction": {
            _details ctrlSetStructuredText (composeText [text "No faction contacts are available."]);
        };
        case "journal": {
            _details ctrlSetStructuredText (composeText [text "No records are available in this section."]);
        };
        default {
            _details ctrlSetStructuredText (composeText [text "No records are available in this section."]);
        };
    };
};

switch (_category) do {
    case "quest": {
        (_display displayCtrl 8553) ctrlSetText "MISSION BRIEF";
        private _state = RPG_clientQuestStates getOrDefault [_key, "unknown"];
        private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _key};
        missionNamespace setVariable ["RPG_selectedQuestId", _key];
        private _statusColor = switch (_state) do {
            case "active": {[0.3, 0.43, 0.23, 1]};
            case "completed": {[0.17, 0.4, 0.27, 1]};
            case "failed": {[0.48, 0.21, 0.18, 1]};
            case "canceled": {[0.22, 0.36, 0.4, 1]};
            default {[0.22, 0.36, 0.4, 1]};
        };
        (_display displayCtrl 8595) ctrlSetBackgroundColor _statusColor;
        (_display displayCtrl 8596) ctrlSetText (toUpper _state);

        if (_definitionIndex < 0) then {
            _details ctrlSetText _key;
            [(_display displayCtrl 8600), ["Quest package data is missing from this build."]] call _setTextBlock;
            [(_display displayCtrl 8601), ["Rebuild the campaign after installing this quest."]] call _setTextBlock;
        } else {
            private _definition = RPG_questDefinitions select _definitionIndex;
            _details ctrlSetText (_definition select 1);
            private _allowCancel = _definition param [12, false];
            private _cancelButton = _display displayCtrl 8602;
            _cancelButton ctrlShow (_allowCancel && {_state isEqualTo "active"});
            [
                _display displayCtrl 8600,
                [
                    format ["REQUIRES CAMPAIGN PROGRESS: %1", _definition select 3],
                    format ["REWARDS: +%1 PROGRESS  /  %2 XP  /  %3 CR", _definition select 4, _definition select 5, _definition select 6]
                ]
            ] call _setTextBlock;

            private _briefing = _definition param [10, ""];
            if (_briefing isEqualTo "") then {
                _briefing = "No story briefing yet. The quest author can add one in quest.json.";
            };
            [(_display displayCtrl 8601), [_briefing]] call _setTextBlock;
        };
    };
    case "task": {
        (_display displayCtrl 8553) ctrlSetText "OBJECTIVE DETAILS";
        private _record = RPG_clientTaskRecords getOrDefault [_key, []];
        if (_record isEqualTo []) then {
            _details ctrlSetText "OBJECTIVE UNAVAILABLE";
            (_display displayCtrl 8595) ctrlSetBackgroundColor [0.12, 0.16, 0.15, 1];
            (_display displayCtrl 8596) ctrlSetText "";
            [(_display displayCtrl 8600), ["This objective is no longer active."]] call _setTextBlock;
            (_display displayCtrl 8601) ctrlSetStructuredText (text "");
        } else {
            _details ctrlSetText (_record select 0);
            (_display displayCtrl 8595) ctrlSetBackgroundColor [0.2, 0.35, 0.42, 1];
            (_display displayCtrl 8596) ctrlSetText "OBJECTIVE";
            [(_display displayCtrl 8600), [format ["STATUS: %1", toUpper (_record select 2)]]] call _setTextBlock;
            [(_display displayCtrl 8601), [_record select 1]] call _setTextBlock;
        };
    };
    case "skill": {
        private _definitionIndex = RPG_skillDefinitions findIf {(_x select 0) isEqualTo _key};
        if (_definitionIndex < 0) then {
            _details ctrlSetText "UNKNOWN SKILL";
            (_display displayCtrl 8597) ctrlSetText "";
            (_display displayCtrl 8598) progressSetPosition 0;
            [(_display displayCtrl 8599), ["No training definition is available."]] call _setTextBlock;
        } else {
            private _definition = RPG_skillDefinitions select _definitionIndex;
            private _characterState = missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew];
            private _skillRanks = [_characterState, "skills", []] call RPG_fnc_characterRecordGet;
            private _rankIndex = _skillRanks findIf {(_x select 0) isEqualTo _key};
            private _rank = if (_rankIndex < 0) then {0} else {(_skillRanks select _rankIndex) select 1};
            private _skillName = RPG_skillNames getOrDefault [_key, _key];
            private _prerequisites = _definition select 2;
            private _prerequisiteText = if (_prerequisites isEqualTo []) then {
                "None"
            } else {
                _prerequisites joinString ", "
            };
            private _effect = switch (_key) do {
                case "medical": {"Shortens revive time for you and your teammates."};
                case "driving": {"Rank 1: drive land/sea vehicles. Rank 2: gunner seats. Rank 3: vehicle repairs."};
                case "piloting": {"Rank 1: pilot aircraft. Rank 2: aircraft gunner seats. Rank 3: vehicle repairs."};
                case "drones": {"Rank 1: small backpack drones. Rank 2: ground drones. Rank 3: large aerial drones."};
                case "stamina": {"Each rank reduces fatigue gained while exerting yourself by 10%."};
                case "strength": {"Each rank further reduces fatigue gained by 5%."};
                case "rifles": {"Allows equipping and using standard rifles. Submachine guns need no training."};
                case "machineGuns": {"Allows equipping and using machine guns, including static ones."};
                case "sniperRifles": {"Allows equipping and using sniper rifles."};
                case "launchers": {"Allows equipping and using launchers, mortars and static missile launchers."};
                case "explosives": {"Allows placing explosives, throwing grenades and firing underbarrel grenade launchers."};
                default {"No gameplay effect has been assigned yet."};
            };
            _details ctrlSetText (toUpper _skillName);
            private _nextCost = [_key, _rank + 1] call RPG_fnc_getSkillCost;
            private _rankText = if (_rank >= (_definition select 1)) then {
                "MASTERED  /  RANK %1"
            } else {
                "RANK %1 / %2     NEXT: %3 SP, %4 MONEY"
            };
            (_display displayCtrl 8597) ctrlSetText format [
                _rankText,
                _rank,
                _definition select 1,
                _nextCost select 0,
                _nextCost select 1
            ];
            (_display displayCtrl 8598) progressSetPosition (_rank / (_definition select 1));
            private _paragraphs = [_effect, format ["PREREQUISITES: %1", _prerequisiteText]];
            if (_rank < (_definition select 1)) then {
                _paragraphs pushBack format [
                    "NEXT RANK COSTS %1 SKILL POINT(S) AND %2 MONEY. TRAIN WITH A TEACHER.",
                    _nextCost select 0, _nextCost select 1
                ];
            } else {
                _paragraphs pushBack "This skill is fully trained.";
            };
            [(_display displayCtrl 8599), _paragraphs] call _setTextBlock;
        };
    };
    case "faction": {
        private _reputation = RPG_clientFactionReputation getOrDefault [_key, 0];
        private _standing = switch (true) do {
            case (_reputation >= 60): {"ALLIED"};
            case (_reputation >= 20): {"FRIENDLY"};
            case (_reputation <= -60): {"HOSTILE"};
            case (_reputation <= -20): {"UNFRIENDLY"};
            default {"NEUTRAL"};
        };
        [
            _details,
            [
                toUpper _key,
                format ["REPUTATION: %1", _reputation],
                format ["STANDING: %1", _standing],
                "Relations are shared across the campaign.",
                "Gameplay effects are not yet connected."
            ]
        ] call _setTextBlock;
    };
    case "journal": {
        private _entry = RPG_clientJournalEntries getOrDefault [_key, []];
        if (_entry isEqualTo []) then {
            [_details, ["This journal entry is no longer available."]] call _setTextBlock;
        } else {
            [_details, [_entry select 0, _entry select 1]] call _setTextBlock;
        };
    };
};
