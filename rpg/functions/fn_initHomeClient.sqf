// Client: adds home 3D labels and map-click fast travel.
if (!hasInterface) exitWith {};
missionNamespace setVariable ["RPG_homeClientRecords", RPG_clientHomes];

private _refreshExistingPurchaseActions = {
    {
        private _logic = _x;
        private _homeId = _logic getVariable ["RPG_homeId", ""];
        if (_homeId isNotEqualTo "") then {
            private _owned = RPG_clientOwnedHomes getOrDefault [_homeId, false];
            if (_owned) then {
                [_logic] call RPG_fnc_removeHomeScrollAction;
            } else {
                [_logic] call RPG_fnc_addHomeScrollAction;
            };
        };
    } forEach (allMissionObjects "Logic");
};
[] call _refreshExistingPurchaseActions;

{
    private _logic = _x;
    private _homeId = _logic getVariable ["RPG_homeId", ""];
    if (_homeId isNotEqualTo "") then {
        [_logic] call RPG_fnc_addHomeScrollAction;
        [_logic] spawn {
            params ["_logic"];
            sleep 1;
            if (!isNull _logic && {_logic getVariable ["RPG_homeId", ""] isNotEqualTo ""}) then {
                [_logic] call RPG_fnc_addHomeScrollAction;
            };
            sleep 2;
            if (!isNull _logic && {_logic getVariable ["RPG_homeId", ""] isNotEqualTo ""}) then {
                [_logic] call RPG_fnc_addHomeScrollAction;
            };
        };
    };
} forEach (allMissionObjects "Logic");

if (isNil "RPG_homeDraw3DStarted") then {
    RPG_homeDraw3DStarted = true;
    addMissionEventHandler ["Draw3D", {
        if (isNull player || {!alive player}) exitWith {};
        {
            private _record = _x;
            private _id = _record select 0;
            private _name = _record select 1;
            private _position = _record select 2;
            private _price = _record select 3;
            if ((_position distance2D player) <= RPG_homeDrawDistance) then {
                private _owned = RPG_clientOwnedHomes getOrDefault [_id, false];
                private _text = if (_owned) then {_name} else {format ["%1 / ¤%2", _name, _price]};
                private _color = if (_owned) then {RPG_homeOwnedSphereColor} else {RPG_homeSphereColor};
                private _labelPosition = [_position select 0, _position select 1, (_position select 2) + 8];
                drawIcon3D ["", _color, _labelPosition, 0, 0, 0, _text, 2, 0.035, "RobotoCondensed", "center"];
            };
        } forEach (values RPG_clientHomes);
    }];
};

if (isNil "RPG_homeMapClickStarted") then {
    RPG_homeMapClickStarted = true;
    [] spawn {
        waitUntil {!isNull (findDisplay 12)};
        private _map = (findDisplay 12) displayCtrl 51;
        _map ctrlAddEventHandler ["MouseButtonDown", {
            params ["_map", "_button", "_x", "_y"];
            if (_button isNotEqualTo 0) exitWith {};
            private _mousePosition = [_x, _y];
            private _nearestHomeId = [_mousePosition] call RPG_fnc_findHomeMarkerAtCursor;
            if (_nearestHomeId isNotEqualTo "") then {
                [_nearestHomeId] remoteExecCall ["RPG_fnc_requestHomeFastTravel", 2];
            };
        }];
    };
};

if (isNil "RPG_homeMapHoverStarted") then {
    RPG_homeMapHoverStarted = true;
    [] spawn {
        waitUntil {!isNull (findDisplay 12)};
        private _map = (findDisplay 12) displayCtrl 51;
        private _hoveredMarker = "";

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
};
