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
    RPG_homeLabelIcon = getMissionPath "rpg\ui\images\home_ca.paa";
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
                private _text = if (_owned) then {_name} else {format ["%1: %2 CR", _name, [_price] call RPG_fnc_getHomePrice]};
                private _color = if (_owned) then {RPG_homeOwnedSphereColor} else {RPG_homeSphereColor};
                private _labelPosition = [_position select 0, _position select 1, (_position select 2) + 8];
                drawIcon3D [
                    RPG_homeLabelIcon, _color, _labelPosition, 1, 1, 0, _text, 2, 0.04, "RobotoCondensedBold", "center"
                ];
            };
        } forEach (values RPG_clientHomes);
    }];
};

call RPG_fnc_initHomeMap;
