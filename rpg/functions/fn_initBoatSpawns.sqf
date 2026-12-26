// Server: starts the single loop that removes left-behind boats and refills all boat spawn points.
if (!isServer) exitWith {};
if (isNil "RPG_boatSpawns") then {RPG_boatSpawns = []};
RPG_boats = [];

[] spawn {
    while {true} do {
        {
            private _boat = _x;
            if (
                ((crew _boat) findIf {alive _x}) < 0 &&
                {
                    !alive _boat ||
                    {(_boat distance2D (_boat getVariable "RPG_boatSpawnPosition")) > RPG_boatSpawnRadius}
                } &&
                {(allPlayers findIf {(_x distance _boat) < RPG_boatKeepDistance}) < 0}
            ) then {
                {_boat deleteVehicleCrew _x} forEach (crew _boat);
                deleteVehicle _boat;
            };
        } forEach RPG_boats;

        // Deletion finishes after this frame, so a new boat must not appear inside an old wreck.
        sleep 1;
        RPG_boats = RPG_boats select {!isNull _x};

        {
            _x params ["_position", "_direction", "_classes"];
            private _nearby = nearestObjects [_position, ["Ship"], RPG_boatSpawnRadius, true];
            // A wreck that is kept because a player is close also blocks the spot.
            if ((_nearby findIf {alive _x || {_x in RPG_boats}}) < 0) then {
                if (_classes isEqualTo []) then {_classes = RPG_boatClasses};
                private _boat = createVehicle [selectRandom _classes, _position, [], 0, "CAN_COLLIDE"];
                _boat setDir _direction;
                _boat setVariable ["RPG_boatSpawnPosition", _position];
                // Default cargo would hand out free items with every new boat.
                clearWeaponCargoGlobal _boat;
                clearMagazineCargoGlobal _boat;
                clearItemCargoGlobal _boat;
                clearBackpackCargoGlobal _boat;
                RPG_boats pushBack _boat;
            };
        } forEach RPG_boatSpawns;

        sleep RPG_boatTickSeconds;
    };
};
