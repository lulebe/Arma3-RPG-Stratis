// Client: finds the owned home marker under the map cursor.
params [["_mousePosition", []]];

if (!hasInterface) exitWith {""};
if (isNull (findDisplay 12) || {_mousePosition isEqualTo []}) exitWith {""};

private _map = (findDisplay 12) displayCtrl 51;
private _nearestHomeId = "";
private _nearestDistance = RPG_homeMarkerHitRadius;

{
    private _record = _x;
    private _homeId = _record select 0;
    private _owned = RPG_clientOwnedHomes getOrDefault [_homeId, false];
    if (_owned) then {
        private _markerName = format ["RPG_home_%1", _homeId];
        private _position = getMarkerPos _markerName;
        private _markerScreenPosition = _map ctrlMapWorldToScreen _position;
        if (_markerScreenPosition isEqualType [] && {count _markerScreenPosition >= 2}) then {
            private _distance = _markerScreenPosition distance2D _mousePosition;
            if (_distance <= _nearestDistance) then {
                _nearestHomeId = _homeId;
                _nearestDistance = _distance;
            };
        };
    };
} forEach (values RPG_clientHomes);

_nearestHomeId
