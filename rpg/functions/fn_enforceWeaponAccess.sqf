params [["_unit", objNull]];

if (!hasInterface || {isNull _unit} || {!local _unit} || {!(_unit isEqualTo player)}) exitWith {};
if !(missionNamespace getVariable ["RPG_clientStateReceived", false]) exitWith {};
if (vehicle _unit isNotEqualTo _unit) exitWith {};

private _weapon = currentWeapon _unit;
([_weapon] call RPG_fnc_getWeaponSkill) params ["_requiredSkill", "_requiredRank"];
if (([_requiredSkill] call RPG_fnc_getSkillRank) >= _requiredRank) exitWith {};

private _fallbackWeapon = "";
{
    private _candidate = _x;
    if (_candidate isNotEqualTo "" && {_candidate isNotEqualTo _weapon}) then {
        ([_candidate] call RPG_fnc_getWeaponSkill) params ["_candidateSkill", "_candidateRank"];
        if (([_candidateSkill] call RPG_fnc_getSkillRank) >= _candidateRank) exitWith {
            _fallbackWeapon = _candidate;
        };
    };
} forEach [
    handgunWeapon _unit,
    primaryWeapon _unit,
    secondaryWeapon _unit
];

_unit selectWeapon _fallbackWeapon;

private _lastNotice = _unit getVariable ["RPG_skillAccessNotice", []];
if (
    (_lastNotice param [0, ""]) isNotEqualTo _weapon ||
    {time - (_lastNotice param [1, -10]) > 3}
) then {
    [
        "TRAINING NEEDED",
        format [
            "That weapon requires %1 rank %2.",
            RPG_skillNames getOrDefault [_requiredSkill, _requiredSkill],
            _requiredRank
        ],
        "rpg\ui\images\lock_ca.paa",
        [0.92, 0.42, 0.34, 1]
    ] call RPG_fnc_showNotice;
    _unit setVariable ["RPG_skillAccessNotice", [_weapon, time]];
};
