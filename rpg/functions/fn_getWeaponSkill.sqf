params [["_weapon", ""]];

if (_weapon isEqualTo "") exitWith {""};

private _overrides = missionNamespace getVariable ["RPG_weaponSkillOverrides", createHashMap];
private _override = _overrides getOrDefault [_weapon, ""];
if (_override isEqualType "" && {_override isNotEqualTo ""}) exitWith {_override};

if (_weapon isEqualTo "Put") exitWith {"explosives"};

private _weaponConfig = configFile >> "CfgWeapons" >> _weapon;
if !(isClass _weaponConfig) exitWith {""};

private _weaponName = toLower _weapon;
private _weaponType = getNumber (_weaponConfig >> "type");
if (_weaponType isEqualTo 4) exitWith {"launchers"};
// Submachine guns need no skill.
if (
    (_weaponName find "smg_") isEqualTo 0 ||
    {(_weaponName find "pdw2000") >= 0} ||
    {toLower getText (_weaponConfig >> "cursor") isEqualTo "smg"}
) exitWith {""};
if (
    (_weaponName find "srifle") >= 0 ||
    {(_weaponName find "sniper") >= 0} ||
    {(_weaponName find "mxm") >= 0}
) exitWith {
    "sniperRifles"
};
if (
    (_weaponName find "lmg") >= 0 ||
    {(_weaponName find "mmg") >= 0} ||
    {(_weaponName find "mgun") >= 0} ||
    {(_weaponName find "mx_sw") >= 0}
) exitWith {
    "machineGuns"
};
if (_weaponType isEqualTo 1) exitWith {"rifles"};

""
