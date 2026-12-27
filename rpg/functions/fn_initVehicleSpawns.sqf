// Server: starts the single loop that removes left-behind vehicles and refills all vehicle spawn points.
if (!isServer) exitWith {};
if (isNil "RPG_vehicleSpawns") then {RPG_vehicleSpawns = []};
RPG_spawnedVehicles = [];

[] spawn {
    while {true} do {
        {
            private _vehicle = _x;
            // Drones always have an AI crew, so they count as empty when nobody is connected.
            private _isEmpty = if (unitIsUAV _vehicle) then {
                !isUAVConnected _vehicle
            } else {
                ((crew _vehicle) findIf {alive _x}) < 0
            };
            if (
                _isEmpty &&
                {
                    !alive _vehicle ||
                    {(_vehicle distance2D (_vehicle getVariable "RPG_vehicleSpawnPosition")) > RPG_vehicleSpawnRadius}
                } &&
                {(allPlayers findIf {(_x distance _vehicle) < RPG_vehicleKeepDistance}) < 0}
            ) then {
                {_vehicle deleteVehicleCrew _x} forEach (crew _vehicle);
                deleteVehicle _vehicle;
            };
        } forEach RPG_spawnedVehicles;

        // Deletion finishes after this frame, so a new vehicle must not appear inside an old wreck.
        sleep 1;
        RPG_spawnedVehicles = RPG_spawnedVehicles select {!isNull _x};

        {
            _x params ["_positionASL", "_direction", "_classes"];
            private _nearby = nearestObjects [_positionASL, ["LandVehicle", "Air", "Ship"], RPG_vehicleSpawnRadius, true];
            // A wreck that is kept because a player is close also blocks the spot.
            if ((_nearby findIf {alive _x || {_x in RPG_spawnedVehicles}}) < 0) then {
                private _class = selectRandom _classes;
                private _position = ASLToAGL _positionASL;
                private _isOnWater = surfaceIsWater _positionASL;
                // Boats start at the water surface; everything else at the height of the Game Logic.
                if (_isOnWater && {_class isKindOf "Ship"}) then {_position set [2, 0]};

                private _vehicle = createVehicle [_class, _position, [], 0, "CAN_COLLIDE"];
                _vehicle setDir _direction;
                // Follow the slope, but stay level on roofs and piers.
                if (!_isOnWater && {(_position select 2) < 0.5}) then {
                    _vehicle setVectorUp (surfaceNormal _position);
                };
                _vehicle setVariable ["RPG_vehicleSpawnPosition", _positionASL];
                // Default cargo would hand out free items with every new vehicle.
                clearWeaponCargoGlobal _vehicle;
                clearMagazineCargoGlobal _vehicle;
                clearItemCargoGlobal _vehicle;
                clearBackpackCargoGlobal _vehicle;
                if (unitIsUAV _vehicle) then {createVehicleCrew _vehicle};
                RPG_spawnedVehicles pushBack _vehicle;
            };
        } forEach RPG_vehicleSpawns;

        sleep RPG_vehicleSpawnTickSeconds;
    };
};
