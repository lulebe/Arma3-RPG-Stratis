params [["_unit", objNull], ["_state", ""]];

if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
if (isNull _unit || {!local _unit}) exitWith {};

switch (_state) do {
    case "downed": {
        _unit setVariable ["RPG_localDowned", true];
        _unit allowDamage false;
        if !(_unit getVariable ["RPG_downedCaptiveSaved", false]) then {
            _unit setVariable ["RPG_downedCaptiveBefore", captive _unit];
            _unit setVariable ["RPG_downedCaptiveSaved", true];
        };
        _unit setCaptive true;
        _unit setUnconscious true;
        _unit setDamage 0.95;

        // Teammates cannot reach a player inside a vehicle, so move them out once it is wrecked or has stopped.
        if (!isNull objectParent _unit) then {
            [_unit] spawn {
                params ["_unit"];
                waitUntil {
                    sleep 0.5;
                    private _vehicle = objectParent _unit;
                    !alive _unit ||
                    {!(_unit getVariable ["RPG_localDowned", false])} ||
                    {isNull _vehicle} ||
                    {!alive _vehicle} ||
                    {isTouchingGround _vehicle && {abs (speed _vehicle) < 5}}
                };
                if (
                    alive _unit &&
                    {_unit getVariable ["RPG_localDowned", false]} &&
                    {!isNull objectParent _unit}
                ) then {
                    moveOut _unit;
                };
            };
        };
    };
    case "revived": {
        private _holdActionId = _unit getVariable ["RPG_teammateReviveHoldActionId", -1];
        if (_holdActionId >= 0) then {
            [_unit, _holdActionId] call BIS_fnc_holdActionRemove;
            _unit setVariable ["RPG_teammateReviveHoldActionId", -1];
        };
        _unit setVariable ["RPG_localDowned", false];
        _unit allowDamage true;
        if (_unit getVariable ["RPG_downedCaptiveSaved", false]) then {
            _unit setCaptive (_unit getVariable ["RPG_downedCaptiveBefore", false]);
            _unit setVariable ["RPG_downedCaptiveSaved", false];
        } else {
            _unit setCaptive false;
        };
        _unit setUnconscious false;
        _unit setDamage 0.95;
        _unit setVariable ["RPG_lastDamageAt", diag_tickTime];
        _unit setVariable ["RPG_nextRegenAt", diag_tickTime + RPG_healthRegenDelaySeconds];
    };
    case "bleedout": {
        private _holdActionId = _unit getVariable ["RPG_teammateReviveHoldActionId", -1];
        if (_holdActionId >= 0) then {
            [_unit, _holdActionId] call BIS_fnc_holdActionRemove;
            _unit setVariable ["RPG_teammateReviveHoldActionId", -1];
        };
        _unit setVariable ["RPG_localDowned", false];
        _unit allowDamage true;
        if (_unit getVariable ["RPG_downedCaptiveSaved", false]) then {
            _unit setCaptive (_unit getVariable ["RPG_downedCaptiveBefore", false]);
            _unit setVariable ["RPG_downedCaptiveSaved", false];
        } else {
            _unit setCaptive false;
        };
        _unit setUnconscious false;
        _unit setDamage 1;
    };
};
