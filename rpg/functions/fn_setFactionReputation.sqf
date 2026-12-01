params [
    ["_factionId", "", [""]],
    ["_reputation", 0, [0]]
];

if (!isServer) exitWith {[false, "Faction reputation can only be changed by the server."]};
if (_factionId isEqualTo "") exitWith {[false, "A faction id is required."]};

_reputation = (_reputation max -100) min 100;
RPG_factionReputation set [_factionId, _reputation];
[] call RPG_fnc_markCampaignDirty;
[true, _reputation]
