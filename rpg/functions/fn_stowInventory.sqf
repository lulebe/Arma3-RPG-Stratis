// Client: puts getUnitLoadout content entries into the player's uniform, vest or backpack.
// What does not fit is laid on the ground. Returns true if everything fit.
//   _entries   : [class, count], [magazine, count, ammo], [[weapon, ...], count] or [backpack, isBackpack]
//   _preferred : container to fill first
params [["_entries", []], ["_preferred", objNull]];

private _containers = ([_preferred, uniformContainer player, vestContainer player, backpackContainer player]) select {!isNull _x};
private _ground = objNull;
{
    _x params ["_item", "_count", ["_ammo", -1]];
    private _isBackpack = _count isEqualType true;
    if (_isBackpack) then {_count = 1};
    private _className = if (_item isEqualType []) then {_item select 0} else {_item};

    for "_i" from 1 to _count do {
        private _index = _containers findIf {_x canAdd _className};
        private _target = objNull;
        if (_index >= 0) then {
            _target = _containers select _index;
        } else {
            if (isNull _ground) then {
                _ground = createVehicle ["GroundWeaponHolder", getPosATL player, [], 0, "CAN_COLLIDE"];
                _ground setPosATL getPosATL player;
            };
            _target = _ground;
        };

        if (_item isEqualType []) then {
            _target addWeaponWithAttachmentsCargoGlobal [_item, 1];
        } else {
            if (_isBackpack) then {
                _target addBackpackCargoGlobal [_item, 1];
            } else {
                if (_ammo >= 0) then {
                    _target addMagazineAmmoCargo [_item, 1, _ammo];
                } else {
                    if (isClass (configFile >> "CfgMagazines" >> _item)) then {
                        _target addMagazineCargoGlobal [_item, 1];
                    } else {
                        _target addItemCargoGlobal [_item, 1];
                    };
                };
            };
        };
    };
} forEach _entries;

isNull _ground
