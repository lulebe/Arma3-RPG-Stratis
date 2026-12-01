// Client: dialogue window key handler. Number keys 1-9 pick that answer, Enter
// picks the highlighted one. Esc is swallowed: the dialogue cannot be force-closed. Returns true when the key was used.
params ["", "_key"];

if (_key isEqualTo 1) exitWith {true};
if (_key >= 2 && {_key <= 10}) exitWith {
    [_key - 2] call RPG_fnc_dialogueSelect;
    true
};
if (_key in [28, 156]) exitWith {
    [] call RPG_fnc_dialogueSelect;
    true
};
false
