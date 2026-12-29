// Server, internal: called when a quest ends. Open tasks take the given state; the task of a
// runtime civilian quest is deleted. The caller publishes the change.
// Tasks of a completed quest leave the logbook about 10 seconds later; those of a failed or
// canceled quest stay until the next mission start.
params [["_questId", ""], ["_state", "canceled"]];

if (!isServer) exitWith {};

RPG_taskRecords deleteAt (format ["task:%1", _questId]);
private _prefix = format ["task:%1:", _questId];
{
    private _record = RPG_taskRecords get _x;
    if ((_x find _prefix) isEqualTo 0 && {(_record select 2) isEqualTo "assigned"}) then {
        // A changed copy: a hosting player's client still holds the old array for comparison.
        _record = +_record;
        _record set [2, _state];
        RPG_taskRecords set [_x, _record];
    };
} forEach (keys RPG_taskRecords);

if (_state isEqualTo "succeeded") then {
    // Long enough for the players to see the "task succeeded" notification.
    [_prefix] spawn {
        params ["_prefix"];
        sleep 10;
        {
            RPG_taskRecords deleteAt _x;
        } forEach ((keys RPG_taskRecords) select {(_x find _prefix) isEqualTo 0});
        [] call RPG_fnc_markCampaignDirty;
    };
};
