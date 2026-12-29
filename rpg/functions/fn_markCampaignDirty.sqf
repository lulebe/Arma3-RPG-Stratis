params [["_characterId", ""]];

if (!isServer) exitWith {};

if (_characterId isEqualTo "") then {
    call RPG_fnc_publishState;
} else {
    [_characterId] call RPG_fnc_publishState;
};

call RPG_fnc_queueCampaignSave;
