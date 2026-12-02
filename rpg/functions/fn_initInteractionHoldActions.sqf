// Client: periodically catches streamed or joined objects and attaches hold actions
// for any interaction options already present on them.
if (!hasInterface) exitWith {};
if !(isNil "RPG_interactionHoldActionsStarted") exitWith {};
RPG_interactionHoldActionsStarted = true;

[] spawn {
    waitUntil {!isNull player};
    while {true} do {
        {
            private _object = _x;
            if (
                !isNull _object &&
                {(_object getVariable ["RPG_interactions", []]) isNotEqualTo []} &&
                {(_object getVariable ["RPG_interactionHoldActionId", -1]) < 0}
            ) then {
                [_object] call RPG_fnc_refreshInteractionHoldAction;
            };
        } forEach (nearestObjects [player, [], 350, true]);
        sleep 1;
    };
};
