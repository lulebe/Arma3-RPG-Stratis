// Client: fades to black, shows until when everyone sleeps, then fades back in.
params [["_timeText", ""]];

if (!hasInterface) exitWith {};
if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};

[_timeText] spawn {
    disableSerialization;
    params ["_timeText"];

    if (visibleMap) then {openMap false};
    // A dialog, not a title layer: it covers the HUD and blocks player input.
    closeDialog 0;
    createDialog "RPG_SleepScreen";
    private _display = findDisplay 9600;
    if (isNull _display) exitWith {};

    (_display displayCtrl 9602) ctrlSetText _timeText;
    private _controls = allControls _display;
    {
        _x ctrlSetFade 1;
        _x ctrlCommit 0;
        _x ctrlSetFade 0;
        _x ctrlCommit RPG_sleepFadeSeconds;
    } forEach _controls;
    sleep (RPG_sleepFadeSeconds + RPG_sleepHoldSeconds - 1);
    // Redraws the clouds to match the new weather. It can freeze briefly, so do it while black.
    simulWeatherSync;
    sleep 1;

    {
        _x ctrlSetFade 1;
        _x ctrlCommit RPG_sleepFadeSeconds;
    } forEach _controls;
    sleep RPG_sleepFadeSeconds;
    _display closeDisplay 0;
};
