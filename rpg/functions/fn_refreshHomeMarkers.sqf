// Server: refreshes visible map markers for owned homes.
params [["_homeId", ""]];

if (!isServer) exitWith {};

private _ids = if (_homeId isEqualTo "") then {keys RPG_homes} else {[_homeId]};
{
    private _id = _x;
    private _record = RPG_homes getOrDefault [_id, []];
    if (_record isNotEqualTo []) then {
        private _name = _record select 1;
        private _owned = RPG_ownedHomes getOrDefault [_id, false];
        private _mapMarkerName = format ["RPG_home_%1", _id];
        deleteMarker _mapMarkerName;
        if (_owned) then {
            private _position = _record select 2;
            createMarker [_mapMarkerName, _position];
            _mapMarkerName setMarkerShape "ICON";
            _mapMarkerName setMarkerType "loc_Tourism";
            _mapMarkerName setMarkerSize [1.2, 1.2];
            _mapMarkerName setMarkerText _name;
            _mapMarkerName setMarkerAlpha 1;
            _mapMarkerName setMarkerColor RPG_homeMarkerColor;
        };
    };
} forEach _ids;
