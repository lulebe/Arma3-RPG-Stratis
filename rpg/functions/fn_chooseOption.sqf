// Client: list selection in the menu of RPG_fnc_openOptionMenu.
params ["_control", "_index"];
if (_index < 0) exitWith {};

private _optionId = _control lbData _index;
(uiNamespace getVariable ["RPG_optionMenuChoice", [{}, []]]) params ["_onChoice", "_args"];
closeDialog 0;
if (_optionId isNotEqualTo "") then {[_optionId, _args] call _onChoice};
