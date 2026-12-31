// Server, internal: removes all dialogue topics of a quest, its offers included, from everyone. Called when
// a quest is canceled or failed, because its steps.sqf stops wherever it is and cannot do it.
params ["_questId"];

if (!isServer) exitWith {};
private _offerId = format ["quest:%1", _questId];
private _prefix = format ["questdialogue:%1:", _questId];
{
    private _source = _x;
    {
        private _topicId = _x select 0;
        if (_topicId isEqualTo _offerId || {(_topicId find _prefix) isEqualTo 0}) then {
            [_source, _topicId] call RPG_fnc_removeDialogueTopic;
        };
    } forEach (_source getVariable ["RPG_dialogueTopics", []]);
} forEach (RPG_questDialogueSources select {!isNull _x}); // people of a removed layer are null
