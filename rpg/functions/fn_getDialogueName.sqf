// Returns the name shown for a speaker: the "RPG_dialogueName" object variable
// (public, set it for named characters) or the unit's own name.
params [["_speaker", objNull, [objNull]]];

if (isNull _speaker) exitWith {""};
private _name = _speaker getVariable ["RPG_dialogueName", ""];
if (_name isEqualTo "") then {
    if (_speaker isKindOf "Man") then {
        _name = name _speaker;
    } else {
        _name = getText (configOf _speaker >> "displayName");
        if (_name isEqualTo "") then {_name = "Object"};
    };
};
_name
