params ["_newUnit", "_oldUnit"];

// Go to the owned home or the Eden marker named respawn_point... that is closest to where the player
// died. Arma itself does not choose by distance. The position comes first, because the server soon
// removes the old body.
private _respawnPoints = (allMapMarkers select {(toLower _x) find "respawn_point" isEqualTo 0}) apply {
    [_oldUnit distance2D (getMarkerPos _x), _x]
};
{
    if (RPG_clientOwnedHomes getOrDefault [_x, false]) then {
        _respawnPoints pushBack [_oldUnit distance2D (_y select 2), _x];
    };
} forEach RPG_clientHomes;
_respawnPoints sort true;
private _closest = _respawnPoints select 0 select 1;
_newUnit setDir (random 360);
if (_closest in RPG_clientHomes) then {
    // Exactly where fast travel goes: homes can be indoors or on an upper floor.
    _newUnit setPosATL ((RPG_clientHomes get _closest) select 2);
} else {
    _newUnit setVehiclePosition [getMarkerPos _closest, [], 0, "NONE"];
};

private _characterId = [_oldUnit] call RPG_fnc_getCharacterId;
if (_characterId isNotEqualTo "") then {
    _newUnit setVariable ["RPG_characterId", _characterId, true];
};
// Unit variables carry over to the new body, but actions and the regeneration loop do not.
{
    _newUnit setVariable _x;
} forEach [
    ["RPG_menuActionAdded", false],
    ["RPG_medicalRegenStarted", false],
    ["RPG_localDowned", false]
];
_newUnit setVariable ["RPG_isDowned", false, true];
[_newUnit] call RPG_fnc_restorePlayerGear;
[] call RPG_fnc_addPlayerMenuAction;
[_newUnit] call RPG_fnc_initMedicalUnit;
[_newUnit] call RPG_fnc_initSkillSystem;
[_newUnit] call RPG_fnc_addSearchAction;
[_newUnit] call RPG_fnc_addRepairAction;
call RPG_fnc_addBriefing;

// Arma tasks belong to the old body: show them again on the new one without notifications.
if !(isNil "RPG_clientTaskObjects") then {
    {
        _newUnit removeSimpleTask ((RPG_clientTaskObjects get _x) select 0);
    } forEach (keys RPG_clientTaskObjects);
    RPG_clientTaskObjects = createHashMap;
    [true] call RPG_fnc_syncTaskPresentation;
};
