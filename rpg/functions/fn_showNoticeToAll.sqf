// Server: shows a notice to every player. Same arguments as RPG_fnc_showNotice.
private _notice = _this;
{
    if (local _x) then {
        _notice call RPG_fnc_showNotice;
    } else {
        _notice remoteExecCall ["RPG_fnc_showNotice", _x];
    };
} forEach allPlayers;
