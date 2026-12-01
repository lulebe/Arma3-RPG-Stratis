// Server: refreshes the automatic quest marker for every object that has an
// explicit quest-offer or quest-dialogue topic. The marker exists exactly while
// at least one attached quest topic is registered.
if (!isServer) exitWith {};

private _sources = missionNamespace getVariable ["RPG_questDialogueSources", []];
private _liveSources = [];
{
    if (!isNull _x) then {
        private _topicSource = _x;
        _liveSources pushBackUnique _topicSource;
        private _hasOffer = false;
        {
            private _topic = _x;
            _topic params ["_topicId"];
            if (
                (_topicId find "quest:" ) isEqualTo 0 ||
                {(_topicId find "questdialogue:" ) isEqualTo 0}
            ) then {_hasOffer = true};
        } forEach (_topicSource getVariable ["RPG_dialogueTopics", []]);

        if (_hasOffer) then {
            [_topicSource] call RPG_fnc_createQuestMarker;
        } else {
            [_topicSource] call RPG_fnc_removeQuestMarker;
        };
    };
} forEach _sources;
missionNamespace setVariable ["RPG_questDialogueSources", _liveSources];
