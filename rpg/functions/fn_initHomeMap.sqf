// Client: adds map-click fast travel and the hover effect of home markers. The map screen is
// rebuilt when a savegame is loaded, so the "already added" mark is kept on the map itself.
if (!hasInterface) exitWith {};
if (
    !isNull (findDisplay 12) &&
    {((findDisplay 12) displayCtrl 51) getVariable ["RPG_homeHandlersAdded", false]}
) exitWith {};

[] spawn {
    disableSerialization;
    waitUntil {!isNull (findDisplay 12)};
    private _map = (findDisplay 12) displayCtrl 51;
    if (_map getVariable ["RPG_homeHandlersAdded", false]) exitWith {};
    _map setVariable ["RPG_homeHandlersAdded", true];

    _map ctrlAddEventHandler ["MouseButtonDown", {
        params ["_map", "_button", "_x", "_y"];
        if (_button isNotEqualTo 0) exitWith {};
        private _mousePosition = [_x, _y];
        private _nearestHomeId = [_mousePosition] call RPG_fnc_findHomeMarkerAtCursor;
        if (_nearestHomeId isNotEqualTo "") then {
            [_nearestHomeId] remoteExecCall ["RPG_fnc_requestHomeFastTravel", 2];
        };
    }];

    _map ctrlAddEventHandler ["MouseMoving", {
        params ["_map", "_x", "_y"];
        private _mousePosition = [_x, _y];
        private _hoverMarkerName = "";
        private _hoverDistance = RPG_homeMarkerHitRadius;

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
                    if (_distance <= _hoverDistance) then {
                        _hoverDistance = _distance;
                        _hoverMarkerName = _markerName;
                    };
                };
            };
        } forEach (values RPG_clientHomes);

        if (!isNil "RPG_homeHoveredMarker") then {
            private _previousMarker = RPG_homeHoveredMarker;
            if (_previousMarker isNotEqualTo _hoverMarkerName && {_previousMarker isNotEqualTo ""}) then {
                private _previousId = _previousMarker select [9, count _previousMarker - 9];
                private _previousRecord = RPG_clientHomes getOrDefault [_previousId, []];
                if (_previousRecord isNotEqualTo []) then {
                    _previousMarker setMarkerSize [1.2, 1.2];
                    _previousMarker setMarkerColor RPG_homeMarkerColor;
                    _previousMarker setMarkerText (_previousRecord select 1);
                };
            };
        };

        if (_hoverMarkerName isNotEqualTo "") then {
            private _homeId = _hoverMarkerName select [9, count _hoverMarkerName - 9];
            private _record = RPG_clientHomes getOrDefault [_homeId, []];
            if (_record isNotEqualTo []) then {
                _hoverMarkerName setMarkerSize [2.2, 2.2];
                _hoverMarkerName setMarkerColor RPG_homeMarkerHoverColor;
                private _hint = if (isNull objectParent player) then {"FAST TRAVEL"} else {"LEAVE VEHICLE TO FAST TRAVEL"};
                _hoverMarkerName setMarkerText format ["%1  /  %2", _record select 1, _hint];
            };
        };
        RPG_homeHoveredMarker = _hoverMarkerName;
    }];
};
