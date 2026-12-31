// Returns [skillId, rank] that a weapon class needs, ["", 0] if it needs no training.
// Client check: ([_skillId] call RPG_fnc_getSkillRank) >= _rank, which is also true for ["", 0].
params [["_weapon", ""]];

if (_weapon isEqualTo "") exitWith {["", 0]};

private _overrides = missionNamespace getVariable ["RPG_weaponSkillOverrides", createHashMap];
private _override = _overrides getOrDefault [_weapon, []];
if (_override isNotEqualTo []) exitWith {_override};

if (_weapon isEqualTo "Put") exitWith {["explosives", 2]};

private _weaponConfig = configFile >> "CfgWeapons" >> _weapon;
if !(isClass _weaponConfig) exitWith {["", 0]};

private _weaponName = toLower _weapon;
private _weaponType = getNumber (_weaponConfig >> "type");
if (_weaponType isEqualTo 4) exitWith {["explosives", 3]};
// Submachine guns need no skill.
if (
    (_weaponName find "smg_") isEqualTo 0 ||
    {(_weaponName find "pdw2000") >= 0} ||
    {toLower getText (_weaponConfig >> "cursor") isEqualTo "smg"}
) exitWith {["", 0]};
if (
    (_weaponName find "srifle") >= 0 ||
    {(_weaponName find "sniper") >= 0} ||
    {(_weaponName find "mxm") >= 0}
) exitWith {
    ["weapons", 3]
};
if (
    (_weaponName find "lmg") >= 0 ||
    {(_weaponName find "mmg") >= 0} ||
    {(_weaponName find "mgun") >= 0} ||
    {(_weaponName find "mx_sw") >= 0}
) exitWith {
    ["weapons", 2]
};
if (_weaponType isEqualTo 1) exitWith {["weapons", 1]};

["", 0]
