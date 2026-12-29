// Server: saves the campaign shortly, together with other changes made until then.
if (!isServer || {RPG_campaignSaveQueued}) exitWith {};
RPG_campaignSaveQueued = true;

[] spawn {
    sleep RPG_saveDebounceSeconds;
    RPG_campaignSaveQueued = false;
    call RPG_fnc_saveCampaignState;
};
