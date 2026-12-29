// Client: gives the player the gear saved for their character, then keeps the saved gear up to date.
if (!hasInterface) exitWith {};

// A snapshot without this character can arrive first. Its empty gear must not replace the saved gear.
waitUntil {
    sleep 0.1;
    RPG_clientStateReceived && {
        !isNil "RPG_clientCharacterId" || {([player] call RPG_fnc_getCharacterId) isEqualTo ""}
    }
};

// Empty for a new character, who keeps the gear from the Eden editor.
RPG_playerGear = [RPG_clientCharacterState, "gear", []] call RPG_fnc_characterRecordGet;
[player] call RPG_fnc_restorePlayerGear;

while {true} do {
    // After a respawn the new body has Arma's default gear until onPlayerRespawn.sqf has restored it.
    if (alive player && {player isEqualTo RPG_gearUnit}) then {
        private _gear = getUnitLoadout player;
        if (_gear isNotEqualTo RPG_playerGear) then {
            RPG_playerGear = _gear;
            if (isServer) then {
                [player, _gear] call RPG_fnc_storePlayerGear;
            } else {
                [player, _gear] remoteExecCall ["RPG_fnc_storePlayerGear", 2];
            };
        };
    };
    sleep RPG_gearCheckSeconds;
};
