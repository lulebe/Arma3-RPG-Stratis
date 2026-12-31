// Client: gives the player's body the hold action that searches dead enemies. It only shows with the
// Scavenger skill and next to a body. Runs at the start and after every respawn.
params [["_unit", objNull]];

if (!hasInterface || {isNull _unit}) exitWith {};

private _icon = "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_search_ca.paa";
[
    _unit,
    "<t color='#C5D79B'>Search body</t>",
    _icon,
    _icon,
    "_this isEqualTo _target && {(['scavenger'] call RPG_fnc_getSkillRank) > 0} && {!isNull ([_this] call RPG_fnc_findSearchableBody)}",
    "!isNull ([_caller] call RPG_fnc_findSearchableBody)",
    {},
    {},
    {
        params ["", "_caller"];
        private _body = [_caller] call RPG_fnc_findSearchableBody;
        if (isServer) then {
            [_body, _caller] call RPG_fnc_requestBodySearch;
        } else {
            [_body, _caller] remoteExecCall ["RPG_fnc_requestBodySearch", 2];
        };
    },
    {},
    [],
    RPG_scavengerSearchSeconds,
    1000,
    false,
    false
] call BIS_fnc_holdActionAdd;
