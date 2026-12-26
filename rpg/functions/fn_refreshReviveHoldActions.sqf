// Client: replaces revive hold actions for a player using the latest medical rank.
params [["_unit", objNull]];

if (!hasInterface || {isNull _unit} || {!local _unit}) exitWith {};

private _characterId = [_unit] call RPG_fnc_getCharacterId;
private _medicalRank = if (_characterId isEqualTo "") then {0} else {
    ["medical"] call RPG_fnc_getSkillRank
};
private _reviveDuration = (RPG_reviveBaseSeconds * (0.5 ^ _medicalRank)) max RPG_reviveMinimumSeconds;

private _selfId = _unit getVariable ["RPG_selfReviveHoldActionId", -1];
if (_selfId >= 0) then {
    [_unit, _selfId] call BIS_fnc_holdActionRemove;
};

private _selfId = [
    _unit,
    "<t color='#C5D79B'>Self-revive</t>",
    "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa",
    "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa",
    "_target getVariable ['RPG_isDowned', false] && {_this isEqualTo _target} && {'FirstAidKit' in items _this}",
    "true",
    {},
    {},
    {
        params ["_target", "_caller"];
        [_caller, _target] remoteExecCall ["RPG_fnc_requestRevive", 2];
    },
    {},
    [],
    _reviveDuration,
    1000,
    false,
    true,
    true,
    1.5,
    "",
    ""
] call BIS_fnc_holdActionAdd;
_unit setVariable ["RPG_selfReviveHoldActionId", _selfId];

{
    private _target = _x;
    if (_target isNotEqualTo _unit && {_target getVariable ["RPG_isDowned", false]}) then {
        private _teammateId = _target getVariable ["RPG_teammateReviveHoldActionId", -1];
        if (_teammateId >= 0 && {(_target getVariable ["RPG_teammateReviveUnit", objNull]) isEqualTo _target}) then {
            [_target, _teammateId] call BIS_fnc_holdActionRemove;
        };

        private _teammateId = [
            _target,
            "<t color='#C5D79B'>Revive teammate</t>",
            "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa",
            "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa",
            "alive _target && {_target getVariable ['RPG_isDowned', false]} && {alive _this} && {!(_this getVariable ['RPG_isDowned', false])} && {_this distance _target <= RPG_reviveDistance} && {'FirstAidKit' in items _this}",
            "alive _caller && {!(_caller getVariable ['RPG_isDowned', false])} && {_caller distance _target <= RPG_reviveDistance} && {'FirstAidKit' in items _caller}",
            {},
            {},
            {
                params ["_target", "_caller"];
                [_caller, _target] remoteExecCall ["RPG_fnc_requestRevive", 2];
            },
            {},
            [],
            _reviveDuration,
            1000,
            false,
            true,
            true,
            1.5,
            "",
            ""
        ] call BIS_fnc_holdActionAdd;
        _target setVariable ["RPG_teammateReviveHoldActionId", _teammateId];
        _target setVariable ["RPG_teammateReviveUnit", _target];
    };
} forEach allUnits;
