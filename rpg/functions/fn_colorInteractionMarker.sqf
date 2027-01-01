// Server, internal: colors the interaction sphere above an object for all players. Merchants and teachers get
// RPG_serviceMarkerColor while they have nothing new to say: no topics but goods and training, and no introduction
// that the players have not heard yet. Runs whenever one of these changes, and does nothing without a sphere.
params ["_target"];

private _sphere = _target getVariable ["RPG_interactionMarker", objNull];
if (isNull _sphere) exitWith {};

private _topicIds = (_target getVariable ["RPG_dialogueTopics", []]) apply {_x select 0};
private _hasNews =
    _topicIds isEqualTo [] ||
    {(_topicIds - RPG_serviceTopicIds) isNotEqualTo []} ||
    {
        (_target getVariable ["RPG_npcIntroduction", []]) isNotEqualTo [] &&
        {!(([_target] call RPG_fnc_getDialogueName) in RPG_metNpcs)}
    };
private _color = [RPG_serviceMarkerColor, RPG_interactionMarkerColor] select _hasNews;
// Every change goes to all machines, so only send real ones.
if (_color isEqualTo (_sphere getVariable ["RPG_markerColor", []])) exitWith {};
_sphere setVariable ["RPG_markerColor", _color];
_sphere setObjectTextureGlobal [0, format (["#(argb,8,8,3)color(%1,%2,%3,1,co)"] + _color)];
