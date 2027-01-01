// Server: removes a dialogue topic; removes the "Interact" option with the last one.
params [["_npc", objNull], ["_topicId", ""]];

if (!isServer || {isNull _npc}) exitWith {};

private _topics = (_npc getVariable ["RPG_dialogueTopics", []]) select {(_x select 0) isNotEqualTo _topicId};
_npc setVariable ["RPG_dialogueTopics", _topics];
if (_topics isEqualTo []) then {
    [_npc, "interact"] call RPG_fnc_removeInteractionOption;
} else {
    [_npc] call RPG_fnc_colorInteractionMarker;
};
