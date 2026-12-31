// Client: calls an air strike on the spot the player looks at. Runs when RPG_airStrikeKey is pressed.
private _target = ["airStrike", RPG_airStrikeRange] call RPG_fnc_prepareSkillCall;
if (_target isEqualTo []) exitWith {};

private _rank = ["airStrike"] call RPG_fnc_getSkillRank;
RPG_skillReadyAt set ["airStrike", time + (RPG_airStrikeCooldownSeconds select (_rank - 1))];
[
    "AIR STRIKE",
    format ["Impact in %1 seconds. Keep your distance!", RPG_airStrikeDelaySeconds select (_rank - 1)],
    RPG_skillIcons get "airStrike"
] call RPG_fnc_showNotice;

if (isServer) then {
    [_target, _rank, player] spawn RPG_fnc_launchAirStrike;
} else {
    [_target, _rank, player] remoteExec ["RPG_fnc_launchAirStrike", 2];
};
