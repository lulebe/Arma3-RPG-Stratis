// Client: adds a player scroll-wheel purchase action for one home.
params [["_logic", objNull]];

if (!hasInterface || {isNull _logic}) exitWith {};

private _homeId = _logic getVariable ["RPG_homeId", ""];
if (_homeId isEqualTo "") exitWith {};
if (!isNil "RPG_clientOwnedHomes" && {RPG_clientOwnedHomes getOrDefault [_homeId, false]}) exitWith {};

private _name = _logic getVariable ["RPG_homeName", "Home"];
private _price = [_logic getVariable ["RPG_homePrice", 0]] call RPG_fnc_getHomePrice;
private _actionId = _logic getVariable ["RPG_homeActionId", -1];
if (_actionId >= 0 && {(_logic getVariable ["RPG_homeActionUnit", objNull]) isEqualTo player}) then {player removeAction _actionId};

private _position = getPosATL _logic;

private _actionId = player addAction [
    format ["<t color='#73B8EB'><img image='rpg\ui\images\home_ca.paa'/> Buy %1: %2 CR</t>", _name, _price],
    {
        params ["", "", "", "_args"];
        _args call RPG_fnc_openHomePurchase;
    },
    [_homeId, _name, _price],
    1.5,
    true,
    true,
    "",
    format [
        "alive _target && {(vehicle _target) distance2D [%1,%2,%3] <= %4}",
        (_position select 0),
        (_position select 1),
        (_position select 2),
        RPG_homePurchaseRadius
    ]
];
_logic setVariable ["RPG_homeActionId", _actionId];
_logic setVariable ["RPG_homeActionUnit", player];
