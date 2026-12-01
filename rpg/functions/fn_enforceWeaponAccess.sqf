params [["_unit", objNull, [objNull]]];

if (!hasInterface || {isNull _unit} || {!local _unit} || {!(_unit isEqualTo player)}) exitWith {};
if !(missionNamespace getVariable ["RPG_clientStateReceived", false]) exitWith {};
if (vehicle _unit isNotEqualTo _unit) exitWith {};

private _weapon = currentWeapon _unit;
private _requiredSkill = [_weapon] call RPG_fnc_getWeaponSkill;
if (_requiredSkill isEqualTo "" || {([_requiredSkill] call RPG_fnc_getSkillRank) >= 1}) exitWith {};

private _fallbackWeapon = "";
{
    private _candidate = _x;
    if (_candidate isNotEqualTo "" && {_candidate isNotEqualTo _weapon}) then {
        private _candidateSkill = [_candidate] call RPG_fnc_getWeaponSkill;
        if (
            _candidateSkill isEqualTo "" ||
            {([_candidateSkill] call RPG_fnc_getSkillRank) >= 1}
        ) exitWith {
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
    {diag_tickTime - (_lastNotice param [1, -10]) > 3}
) then {
    systemChat format ["Requires %1 training to use that weapon.", _requiredSkill];
    _unit setVariable ["RPG_skillAccessNotice", [_weapon, diag_tickTime]];
};
