// Freezes and protects a unit during a dialogue (invincible, ignored by AI, an NPC
// also stops moving) or restores it. Dispatches to wherever the unit is local.
params [["_unit", objNull, [objNull]], ["_on", true, [true]]];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {
    [_unit, _on] remoteExecCall ["RPG_fnc_protectDialogueUnit", _unit];
};
if (!isServer && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};

if (_on) then {
    if (_unit getVariable ["RPG_dialogueProtected", false]) exitWith {};
    _unit setVariable ["RPG_dialogueSaved", [isDamageAllowed _unit, captive _unit]];
    _unit setVariable ["RPG_dialogueProtected", true];
    _unit allowDamage false;
    _unit setCaptive true;
    if (isPlayer _unit) then {
        [_unit] spawn {
            params ["_unit"];
            private _position = getPosASL _unit;
            while {_unit getVariable ["RPG_dialogueProtected", false]} do {
                if (vehicle _unit isEqualTo _unit) then {
                    if ((getPosASL _unit) distance _position > 0.3) then {
                        _unit setPosASL _position;
                    };
                    _unit setVelocity [0, 0, 0];
                } else {
                    _position = getPosASL _unit;
                };
                sleep 0.05;
            };
        };
    } else {
        _unit disableAI "PATH";
        _unit disableAI "MOVE";
        _unit moveTo (getPosATL _unit);
        if (!isNull group _unit) then {
            doStop _unit;
        };
    };
} else {
    if !(_unit getVariable ["RPG_dialogueProtected", false]) exitWith {};
    (_unit getVariable ["RPG_dialogueSaved", [true, false]]) params ["_damageAllowed", "_captive"];
    _unit setVariable ["RPG_dialogueProtected", false];
    _unit allowDamage _damageAllowed;
    _unit setCaptive _captive;
    if (!isPlayer _unit) then {
        _unit enableAI "PATH";
        _unit enableAI "MOVE";
        if (!isNull group _unit) then {
            _unit doWatch objNull;
        };
    };
};
