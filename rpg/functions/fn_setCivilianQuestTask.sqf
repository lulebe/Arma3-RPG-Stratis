// Server: writes the one objective of a runtime civilian quest. Players see "objective updated" when it changes.
//   _title : optional, instead of the quest's name.
params ["_questId", "_description", "_destination", ["_title", ""]];

// A player can cancel the quest at any moment, also while another one is still talking for it.
if (([_questId] call RPG_fnc_getQuestStatus) isNotEqualTo "active") exitWith {};
if (_title isEqualTo "") then {
    _title = (RPG_questDefinitions select (RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId})) select 1;
};
[format ["task:%1", _questId], _title, _description, "assigned", _destination, "campaign", ""] call RPG_fnc_setTask;
