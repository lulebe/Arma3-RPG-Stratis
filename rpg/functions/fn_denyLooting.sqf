// Client: returns true and tells the player why if one of the containers belongs to a dead person.
//   _this : containers. A body, a backpack it wears and a weapon it dropped all count.
private _isLooting = _this findIf {
    [_x, objectParent _x, getCorpse _x] findIf {_x isKindOf "CAManBase" && {!alive _x}} >= 0
} >= 0;

if (_isLooting) then {
    [
        "NO LOOTING",
        "You can't take gear from the dead. Step away from the body to open your own inventory.",
        "rpg\ui\images\lock_ca.paa",
        [0.92, 0.42, 0.34, 1]
    ] call RPG_fnc_showNotice;
};
_isLooting
