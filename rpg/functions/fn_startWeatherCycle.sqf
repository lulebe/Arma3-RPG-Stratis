// Server: starts the single loop that slowly changes the weather during play. Calling it again
// restarts the wait, so the weather after sleeping also stays for one full interval.
if (!isServer) exitWith {};
terminate (missionNamespace getVariable ["RPG_weatherThread", scriptNull]);

RPG_weatherThread = [] spawn {
    private _steps = round (RPG_weatherTransitionSeconds / 60) max 1;
    sleep RPG_weatherIntervalSeconds;

    while {true} do {
        (call RPG_fnc_pickWeather) params ["_overcast", "_rain", "_targetWind"];
        private _startWind = wind select [0, 2];

        RPG_weatherTransitionSeconds setOvercast _overcast;
        RPG_weatherTransitionSeconds setRain _rain;
        // setWind has no transition time, so move the wind in small steps.
        for "_step" from 1 to _steps do {
            sleep (RPG_weatherTransitionSeconds / _steps);
            private _wind = vectorLinearConversion [0, _steps, _step, _startWind + [0], _targetWind + [0], true];
            setWind [_wind select 0, _wind select 1, true];
        };

        // Rain fades out again before the next change.
        private _holdSeconds = (RPG_weatherIntervalSeconds - RPG_weatherTransitionSeconds) max 60;
        if (_rain > 0) then {_holdSeconds setRain 0};
        sleep _holdSeconds;
    };
};
