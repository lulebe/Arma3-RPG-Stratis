// Server: shows a merchant or teacher on the map of all players once any player has talked to them.
// RPG_fnc_registerMerchant, RPG_fnc_registerSkillTeacher and RPG_fnc_npcMarkerTitle call it at every mission start, and
// RPG_fnc_startDialogue calls it with _isTalking = true when a conversation starts.
// RPG_metNpcs, which is saved, holds the dialogue names of the NPCs that players have talked to. It also decides
// whether an NPC still says their introduction (RPG_fnc_startDialogue).
params [["_npc", objNull], ["_isTalking", false]];

private _name = [_npc] call RPG_fnc_getDialogueName;
private _markerName = format ["RPG_npc_%1", _name];
private _topicIds = (_npc getVariable ["RPG_dialogueTopics", []]) apply {_x select 0};
if ((_topicIds arrayIntersect ["merchant:vehicles", "merchant:gear", "train"]) isEqualTo []) exitWith {
    deleteMarker _markerName;
};

if (_isTalking && {!(_name in RPG_metNpcs)}) then {
    RPG_metNpcs pushBack _name;
    call RPG_fnc_queueCampaignSave;
};
if !(_name in RPG_metNpcs) exitWith {};

// The last command is global and sends the whole marker, also to players who join later.
deleteMarker _markerName;
createMarkerLocal [_markerName, getPosATL _npc];
_markerName setMarkerTypeLocal RPG_npcMarkerType;
_markerName setMarkerColorLocal RPG_npcMarkerColor;
_markerName setMarkerText (_npc getVariable ["RPG_npcMarkerTitle", _npc getVariable ["RPG_merchantName", "Teacher"]]);
