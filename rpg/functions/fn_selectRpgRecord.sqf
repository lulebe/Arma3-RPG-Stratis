// Client: shows the details of the row selected in a list of the Campaign Hub.
//   _category : "quest", "task", "skill", "faction", "journal" or "recipient".
//   _event    : [list control, row], as onLBSelChanged gives it. A row without a record clears the details.
params [["_category", ""], ["_event", []]];

if (!hasInterface || {count _event < 2}) exitWith {};
private _display = uiNamespace getVariable ["RPG_display", displayNull];
if (isNull _display) exitWith {};

_event params ["_list", "_index"];
private _key = if (_index < 0) then {""} else {_list lbData _index};

private _setLines = {
    params ["_idc", "_lines"];
    private _parts = [];
    {
        if (_forEachIndex > 0) then {_parts pushBack lineBreak};
        _parts pushBack (if (_x isEqualType "") then {text _x} else {_x});
    } forEach _lines;
    (_display displayCtrl _idc) ctrlSetStructuredText (if (_parts isEqualTo []) then {text ""} else {composeText _parts});
};
private _makeHeading = {
    params ["_text", ["_size", "1.3"], ["_color", [0.98, 0.96, 0.83, 1]]];
    private _heading = text _text;
    _heading setAttributes [
        "font", "RobotoCondensedBold", "size", _size, "color", _color call BIS_fnc_colorRGBAtoHTML
    ];
    _heading
};
private _setIcon = {
    params ["_idc", "_icon", "_color"];
    private _control = _display displayCtrl _idc;
    _control ctrlSetText _icon;
    _control ctrlSetTextColor _color;
};

switch (_category) do {
    case "quest": {
        private _cancelButton = _display displayCtrl 8624;
        _cancelButton ctrlShow false;
        // An empty list keeps the ID, so that a quest is still selected after the next update.
        if (_key isEqualTo "") exitWith {
            (_display displayCtrl 8605) ctrlShow false;
            [8606, [["No operation selected"] call _makeHeading]] call _setLines;
            [8621, []] call _setLines;
            [8622, ["Talk to people around Stratis to find work."]] call _setLines;
        };
        RPG_selectedQuestId = _key;
        private _state = RPG_clientQuestStates getOrDefault [_key, "unknown"];
        ([_state] call RPG_fnc_getQuestStateStyle) params ["_icon", "_color"];
        (_display displayCtrl 8605) ctrlShow true;
        [8605, _icon, _color] call _setIcon;
        private _status = [toUpper _state, "1", _color] call _makeHeading;

        private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _key};
        if (_definitionIndex < 0) exitWith {
            [8606, [[_key] call _makeHeading, _status]] call _setLines;
            [8621, []] call _setLines;
            [8622, ["Quest package data is missing from this build. Rebuild the campaign after installing this quest."]] call _setLines;
        };
        private _definition = RPG_questDefinitions select _definitionIndex;
        [8606, [[_definition select 1] call _makeHeading, _status]] call _setLines;
        private _metadata = [
            format ["Rewards: %1 XP, %2 CR, +%3 campaign progress", _definition select 5, [_key, _definition select 6] call RPG_fnc_getQuestMoney, _definition select 4]
        ];
        if ((_definition select 3) > 0) then {
            _metadata pushBack format ["Needs campaign progress %1", _definition select 3];
        };
        [8621, _metadata] call _setLines;
        private _briefing = _definition param [10, ""];
        if (_briefing isEqualTo "") then {
            _briefing = "No story briefing yet. The quest author can add one in quest.json.";
        };
        [8622, [_briefing]] call _setLines;
        _cancelButton ctrlShow ((_definition param [12, false]) && {_state isEqualTo "active"});
    };
    case "task": {
        private _record = RPG_clientTaskRecords getOrDefault [_key, []];
        if (_record isEqualTo []) exitWith {};
        _record params ["_title", "_description", "_state"];
        ([_state] call RPG_fnc_getQuestStateStyle) params ["_icon", "_color"];
        // The button would cancel the quest selected before, which is no longer the one shown.
        (_display displayCtrl 8624) ctrlShow false;
        (_display displayCtrl 8605) ctrlShow true;
        [8605, _icon, _color] call _setIcon;
        [8606, [
            [_title] call _makeHeading,
            [format ["OBJECTIVE: %1", toUpper _state], "1", _color] call _makeHeading
        ]] call _setLines;
        [8621, []] call _setLines;
        [8622, [_description]] call _setLines;
    };
    case "skill": {
        private _definitionIndex = RPG_skillDefinitions findIf {(_x select 0) isEqualTo _key};
        if (_definitionIndex < 0) exitWith {
            (_display displayCtrl 8637) ctrlSetText "PICK A SKILL";
            (_display displayCtrl 8638) ctrlSetText "";
            {[_x, []] call _setLines} forEach [8651, 8652];
        };
        private _maxRank = (RPG_skillDefinitions select _definitionIndex) select 1;
        private _rank = [_key] call RPG_fnc_getSkillRank;
        private _isTrained = _rank > 0;
        private _icon = RPG_skillIcons getOrDefault [_key, "rpg\ui\images\skill_other_ca.paa"];
        [8636, _icon, [[0.42, 0.48, 0.44, 1], [0.95, 0.68, 0.27, 1]] select _isTrained] call _setIcon;
        (_display displayCtrl 8635) ctrlSetText _icon;
        (_display displayCtrl 8637) ctrlSetText (toUpper (RPG_skillNames getOrDefault [_key, _key]));
        (_display displayCtrl 8638) ctrlSetText format ["RANK %1 OF %2", _rank, _maxRank];
        (_display displayCtrl 8651) ctrlSetStructuredText ([_rank, _maxRank] call RPG_fnc_getSkillPips);

        private _keyHint = {
            params ["_userKey"];
            if (actionKeys _userKey isEqualTo []) then {
                format ["Set a key first: Controls, Custom Controls, Use Action %1.", _userKey select [4]]
            } else {
                format ["Key: %1.", actionKeysNames _userKey]
            }
        };
        private _effect = switch (_key) do {
            case "medical": {"Shortens revive time for you and your teammates."};
            case "driving": {"Rank 1: drive land vehicles. Rank 2: gunner seats. Rank 3: vehicle repairs."};
            case "piloting": {"Rank 1: pilot aircraft. Rank 2: aircraft gunner seats. Rank 3: vehicle repairs."};
            case "drones": {"Rank 1: small backpack drones. Rank 2: ground drones. Rank 3: large aerial drones."};
            case "stamina": {"Each rank reduces fatigue gained while exerting yourself by 10%."};
            case "strength": {"Each rank reduces damage taken by 5%, speeds up health recovery by 5% and gives you more time while downed."};
            case "weapons": {"Rank 1: rifles. Rank 2: machine guns, including static ones. Rank 3: sniper rifles. Pistols and submachine guns need no training."};
            case "explosives": {"Rank 1: grenades and underbarrel grenade launchers. Rank 2: explosive charges and mines. Rank 3: launchers, mortars and static missile launchers."};
            case "airStrike": {
                format [
                    "A jet bombs the spot you look at, up to %1 m away. Rank 1: impact after %2 s. Rank 2: after %3 s, and ready again sooner. Rank 3: bigger blast. %4",
                    RPG_airStrikeRange,
                    RPG_airStrikeDelaySeconds select 0,
                    RPG_airStrikeDelaySeconds select 1,
                    [RPG_airStrikeKey] call _keyHint
                ]
            };
            case "supplyDrop": {
                format [
                    "A crate lands where you look. Rank 1: First Aid Kits and magazines. Rank 2: also rockets, grenades and explosives. Rank 3: or one of your unlocked vehicles, except planes. A crate costs %1 CR, a vehicle %2 CR. %3",
                    RPG_supplyDropCratePrice, RPG_supplyDropVehiclePrice,
                    [RPG_supplyDropKey] call _keyHint
                ]
            };
            case "scavenger": {
                format [
                    "Search dead enemies. Rank 1: money. Rank 2: also ammunition for your main weapon and pistol. Rank 3: a %1%2 chance to unlock the enemy's weapon at your homes.",
                    round (RPG_scavengerUnlockChance * 100), "%"
                ]
            };
            case "negotiator": {
                format [
                    "Rank 1: merchants charge you %1%4 less. Rank 2: errands pay you %2%4 more. Rank 3: homes cost you %3%4 less, and killing a civilian costs less goodwill.",
                    round (RPG_negotiatorMerchantDiscount * 100), round (RPG_negotiatorErrandBonus * 100),
                    round (RPG_negotiatorHomeDiscount * 100), "%"
                ]
            };
            default {"No gameplay effect has been assigned yet."};
        };
        private _lines = [_effect, ""];
        if (_rank < _maxRank) then {
            ([_key, _rank + 1] call RPG_fnc_getSkillCost) params ["_pointCost", "_moneyCost"];
            _lines append [
                ["NEXT RANK", "1", [0.78, 0.86, 0.64, 1]] call _makeHeading,
                format ["%1 skill point%2 and %3 CR, from a teacher", _pointCost, ["s", ""] select (_pointCost isEqualTo 1), _moneyCost]
            ];
        } else {
            _lines pushBack (["FULLY TRAINED", "1", [0.95, 0.68, 0.27, 1]] call _makeHeading);
        };
        [8652, _lines] call _setLines;
    };
    case "faction": {
        private _hasFaction = _key isNotEqualTo "";
        {(_display displayCtrl _x) ctrlShow _hasFaction} forEach [8666, 8668, 8669, 8670, 8671, 8672, 8673, 8674];
        if (!_hasFaction) exitWith {
            (_display displayCtrl 8667) ctrlSetText "NO FACTIONS YET";
            [8681, ["A faction appears here once your actions change what it thinks of you."]] call _setLines;
        };
        private _reputation = RPG_clientFactionReputation getOrDefault [_key, 0];
        ([_reputation] call RPG_fnc_getFactionStanding) params ["_standing", "_color"];
        (_display displayCtrl 8666) ctrlSetTextColor _color;
        (_display displayCtrl 8667) ctrlSetText (toUpper _key);
        (_display displayCtrl 8668) ctrlSetText format ["%1  (%2)", toUpper _standing, _reputation];
        (_display displayCtrl 8668) ctrlSetTextColor _color;
        (_display displayCtrl 8670) progressSetPosition (((_reputation + 100) / 200) max 0 min 1);
        [8681, [
            "Everyone in the campaign shares this reputation.",
            [
                "It has no effect yet.",
                "The better it is, the less civilian merchants and skill teachers charge."
            ] select (_key isEqualTo "civilians")
        ]] call _setLines;
    };
    case "journal": {
        private _entry = RPG_clientJournalEntries getOrDefault [_key, ["No entry selected", ""]];
        [8697, [[_entry select 0] call _makeHeading]] call _setLines;
        [8711, [_entry select 1]] call _setLines;
    };
    case "recipient": {
        (_display displayCtrl 8730) ctrlSetText (if (_key isEqualTo "") then {"Pick a player"} else {_list lbText _index});
    };
};
