// Server: installs one mission-wide kill handler, for civilian reputation, searchable bodies and dropped weapons.
// It does not add event handlers to living units or polling loops.
if (!isServer) exitWith {};
if (!isNil "RPG_civilianReputationInitialized") exitWith {};

RPG_civilianReputationInitialized = true;

addMissionEventHandler ["EntityKilled", {
    params ["_killed", "_killer", "_instigator"];
    [_killed, _killer, _instigator] call RPG_fnc_handleCivilianKilled;
    [_killed] call RPG_fnc_markSearchableBody;
    // Without its body, a dropped weapon could be looted (RPG_fnc_denyLooting), so they go together.
    if (_killed isKindOf "CAManBase") then {
        _killed addEventHandler ["Deleted", {
            params ["_body"];
            {deleteVehicle _x} forEach (getCorpseWeaponholders _body);
        }];
    };
}];
