params [["_characterId", "", [""]]];

if (!isServer) exitWith {};

if (_characterId isEqualTo "") then {
    call RPG_fnc_publishState;
} else {
    [_characterId] call RPG_fnc_publishState;
};

if (RPG_campaignSaveQueued) exitWith {};
RPG_campaignSaveQueued = true;

[] spawn {
    sleep RPG_saveDebounceSeconds;
    RPG_campaignSaveQueued = false;
    call RPG_fnc_saveCampaignState;
};
