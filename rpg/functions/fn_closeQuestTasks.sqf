// Server, internal: called when a quest ends. Open tasks take the given state and stay in the
// logbook until the next mission start; the task of a runtime civilian quest is deleted.
// The caller publishes the change.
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
