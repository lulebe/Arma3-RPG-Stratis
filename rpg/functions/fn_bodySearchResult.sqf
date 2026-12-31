// Client: hands over ammunition found on a dead enemy and tells the player what they found.
//   _money        : amount found, already added by the server.
//   _hasAmmo      : true if there is also ammunition for the player's main weapon and pistol.
//   _unlockedName : name of a weapon that is now free at the player's home terminals, or "".
params [["_money", 0], ["_hasAmmo", false], ["_unlockedName", ""]];

if (!hasInterface) exitWith {};

private _found = [format ["%1 CR", _money]];
if (_hasAmmo) then {
    RPG_scavengerMagazineLimits params ["_primaryLimit", "_handgunLimit"];
    private _hasPrimaryAmmo = [primaryWeapon player, _primaryLimit] call RPG_fnc_scavengeAmmo;
    private _hasHandgunAmmo = [handgunWeapon player, _handgunLimit] call RPG_fnc_scavengeAmmo;
    if (_hasPrimaryAmmo || _hasHandgunAmmo) then {_found pushBack "ammo"};
};
["BODY SEARCHED", _found joinString ", ", RPG_skillIcons get "scavenger"] call RPG_fnc_showNotice;

if (_unlockedName isNotEqualTo "") then {
    [
        "WEAPON UNLOCKED",
        format ["%1 is now free at the gear terminals of your homes.", _unlockedName],
        "rpg\ui\images\skill_rifles_ca.paa",
        [0.52, 0.84, 0.5, 1],
        "TaskSucceeded"
    ] call RPG_fnc_showNotice;
};
