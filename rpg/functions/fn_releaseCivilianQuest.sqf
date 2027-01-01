// Server, internal: lets go of everyone and everything in a runtime civilian quest that ends, for finish,
// cancel and fail. The giver and the other people become ambient civilians again. What is left is
// deleted by RPG_fnc_cleanupQuest.
params ["_giver", "_questId"];

[format ["task:%1", _questId]] call RPG_fnc_removeTask;
[_questId] call RPG_fnc_removeQuestTopics;

(RPG_runtimeQuestAssets get format ["%1:runtime", _questId]) params ["_objects", "", "", "", "", "_markers"];
private _people = _objects select {_x isKindOf "CAManBase" && {alive _x}};
{
    private _person = _x;
    _objects deleteAt (_objects find _person);
    [_person, []] call RPG_fnc_registerAmbientDialogue;
    if (!isNull objectParent _person) then {moveOut _person};
    _person allowDamage true;
    _person setCaptive false;
    // Only agents can wander. Others stay where they are until the players have left.
    _person setVariable ["RPG_ambientCivilian", true];
    _person setVariable ["RPG_civilianWander", isNull group _person];
    _person setVariable ["RPG_civilianNextMove", time + 5];
    RPG_civilians pushBack _person;
} forEach _people;
{
    private _object = _x;
    {
        [_object, _x select 0] call RPG_fnc_removeInteractionOption;
    } forEach (_object getVariable ["RPG_interactions", []]);
} forEach (_objects select {!isNull _x});
{deleteMarker _x} forEach _markers;

// The giver is gone when the quest failed because they died.
if (!isNull _giver) then {
    [_giver] call RPG_fnc_endCivilianPersistence;
    _giver setVariable ["RPG_civilianQuestActive", false];
    _giver setVariable ["RPG_civilianQuestActiveId", ""];
};
