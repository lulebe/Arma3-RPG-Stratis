// Client: removes a home scroll-wheel purchase action.
params [["_logic", objNull]];

if (!hasInterface || {isNull _logic}) exitWith {};

private _actionId = _logic getVariable ["RPG_homeActionId", -1];
if (_actionId >= 0 && {(_logic getVariable ["RPG_homeActionUnit", objNull]) isEqualTo player}) then {
    player removeAction _actionId;
    _logic setVariable ["RPG_homeActionId", -1];
};
