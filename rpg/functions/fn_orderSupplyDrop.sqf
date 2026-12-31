// Client: orders a supply drop if the player can pay for it and there is room to land.
//   _optionId : "crate" or the class of an unlocked vehicle.
//   _target   : position ASL the player looked at.
params [["_optionId", ""], ["_target", [0, 0, 0]]];

private _icon = RPG_skillIcons get "supplyDrop";
private _red = [0.92, 0.42, 0.34, 1];
private _isCrate = _optionId isEqualTo "crate";
private _className = [_optionId, RPG_supplyDropCrateClass] select _isCrate;
private _price = [RPG_supplyDropVehiclePrice, RPG_supplyDropCratePrice] select _isCrate;
if (([RPG_clientCharacterState, "money", 0] call RPG_fnc_characterRecordGet) < _price) exitWith {
    ["NOT ENOUGH MONEY", format ["This supply drop costs %1 CR.", _price], _icon, _red] call RPG_fnc_showNotice;
};

private _position = [_target select 0, _target select 1, 0] findEmptyPosition [0, RPG_supplyDropSearchRadius, _className];
if (_position isEqualTo [] || {surfaceIsWater _position}) exitWith {
    ["NO ROOM TO LAND", "Look at open ground.", _icon, _red] call RPG_fnc_showNotice;
};
_position set [2, 0];

RPG_skillReadyAt set ["supplyDrop", time + RPG_supplyDropCooldownSeconds];
[
    "SUPPLY DROP",
    format ["It lands in %1 seconds.", round (RPG_supplyDropHeight / RPG_supplyDropSpeed)],
    _icon
] call RPG_fnc_showNotice;

if (isServer) then {
    [_className, _position, player] spawn RPG_fnc_launchSupplyDrop;
} else {
    [_className, _position, player] remoteExec ["RPG_fnc_launchSupplyDrop", 2];
};
