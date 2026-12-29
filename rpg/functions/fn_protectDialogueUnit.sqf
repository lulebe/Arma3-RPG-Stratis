// Freezes and protects a player or quest source during a dialogue, or restores it.
// Works for NPC units, vehicles and other objects. Dispatches to the unit locality.
//   _partner : optional, the player an NPC turns to.
params [["_unit", objNull], ["_on", true], ["_partner", objNull]];

if (isNull _unit) exitWith {};
if (!local _unit) exitWith {
    [_unit, _on, _partner] remoteExecCall ["RPG_fnc_protectDialogueUnit", _unit];
};
if (!isServer && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};

if (_on) then {
    if (_unit getVariable ["RPG_dialogueProtected", false]) exitWith {};
    private _captive = if (_unit isKindOf "Man") then {captive _unit} else {false};
    private _engineOn = if (_unit isKindOf "Air" || {_unit isKindOf "LandVehicle"} || {_unit isKindOf "Ship"}) then {isEngineOn _unit} else {false};
    private _lock = if (_unit isKindOf "Air" || {_unit isKindOf "LandVehicle"} || {_unit isKindOf "Ship"}) then {locked _unit} else {0};
    private _isNpc = _unit isKindOf "Man" && {!isPlayer _unit};
    private _pathOn = !_isNpc || {_unit checkAIFeature "PATH"};
    private _moveOn = !_isNpc || {_unit checkAIFeature "MOVE"};
    _unit setVariable ["RPG_dialogueSaved", [isDamageAllowed _unit, _captive, _engineOn, _lock, _pathOn, _moveOn]];
    _unit setVariable ["RPG_dialogueProtected", true];
    _unit allowDamage false;
    if (_unit isKindOf "Man") then {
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
            if (!isNull _partner) then {
                // It may still be waiting to turn the NPC back after an earlier conversation.
                terminate (_unit getVariable ["RPG_dialogueFaceThread", scriptNull]);
                _unit setVariable ["RPG_dialogueFaceThread", [_unit, _partner] spawn RPG_fnc_faceDialoguePlayer];
            };
        };
    } else {
        if (_unit isKindOf "Air" || {_unit isKindOf "LandVehicle"} || {_unit isKindOf "Ship"}) then {
            _unit setVelocity [0, 0, 0];
            _unit engineOn false;
            _unit lock 2;
        };
    };
} else {
    if !(_unit getVariable ["RPG_dialogueProtected", false]) exitWith {};
    (_unit getVariable ["RPG_dialogueSaved", [true, false, false, 0, true, true]]) params ["_damageAllowed", "_captive", "_engineOn", "_lock", "_pathOn", "_moveOn"];
    _unit setVariable ["RPG_dialogueProtected", false];
    _unit allowDamage _damageAllowed;
    if (_unit isKindOf "Man") then {
        _unit setCaptive _captive;
    };
    if (_unit isKindOf "Man" && {!isPlayer _unit}) then {
        if (_pathOn) then {_unit enableAI "PATH"};
        if (_moveOn) then {_unit enableAI "MOVE"};
        if (!isNull group _unit) then {
            _unit doWatch objNull;
        };
    };
    if (_unit isKindOf "Air" || {_unit isKindOf "LandVehicle"} || {_unit isKindOf "Ship"}) then {
        _unit engineOn _engineOn;
        _unit lock _lock;
    };
};
