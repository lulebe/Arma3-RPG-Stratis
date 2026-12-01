params [
    ["_unit", objNull, [objNull]],
    ["_state", "", [""]]
];

if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
if (isNull _unit || {!local _unit}) exitWith {};

switch (_state) do {
    case "downed": {
        _unit setVariable ["RPG_localDowned", true];
        _unit setUnconscious true;
    };
    case "revived": {
        _unit setVariable ["RPG_localDowned", false];
        _unit setUnconscious false;
        _unit setDamage 0.5;
        _unit setVariable ["RPG_lastDamageAt", diag_tickTime];
        _unit setVariable ["RPG_nextRegenAt", diag_tickTime + RPG_healthRegenDelaySeconds];
    };
    case "bleedout": {
        _unit setVariable ["RPG_localDowned", false];
        _unit setUnconscious false;
        _unit setDamage 1;
    };
};
