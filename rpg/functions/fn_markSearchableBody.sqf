// Server: marks a killed enemy soldier as a body that players with the Scavenger skill can search.
params [["_body", objNull]];

if (
    !isServer || {!(_body isKindOf "CAManBase")} || {isPlayer _body} || {isNull group _body} ||
    {((side group _body) getFriend resistance) >= 0.6}
) exitWith {};

// The weapon falls to the ground after death, so remember it now. The class config is for the case that it
// is gone already.
private _weapon = primaryWeapon _body;
if (_weapon isEqualTo "") then {
    private _rifles = (getArray (configOf _body >> "weapons")) select {
        getNumber (configFile >> "CfgWeapons" >> _x >> "type") isEqualTo 1
    };
    _weapon = _rifles param [0, ""];
};
_body setVariable ["RPG_searchWeapon", _weapon];
_body setVariable ["RPG_isSearchable", true, true];
