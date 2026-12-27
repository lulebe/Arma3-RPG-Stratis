// Server: starts the single loop that slowly changes the weather during play. Calling it again
// restarts the wait, so the weather after sleeping also stays for one full interval.
if (!isServer) exitWith {};
terminate (missionNamespace getVariable ["RPG_weatherThread", scriptNull]);

RPG_weatherThread = [] spawn {
    private _steps = round (RPG_weatherTransitionSeconds / 60) max 1;
    sleep RPG_weatherIntervalSeconds;

    while {true} do {
        private _nextChange = time + RPG_weatherIntervalSeconds;
        ([] call RPG_fnc_pickWeather) params ["_overcast", "_rain", "_targetWind"];
        private _startWind = wind select [0, 2];

        RPG_weatherTransitionSeconds setOvercast _overcast;
        // setWind has no transition time, so move the wind in small steps.
        for "_step" from 1 to _steps do {
            sleep (RPG_weatherTransitionSeconds / _steps);
            private _wind = vectorLinearConversion [0, _steps, _step, _startWind + [0], _targetWind + [0], true];
            setWind [_wind select 0, _wind select 1, true];
        };

        // Clouds can take most of an hour to grow, so rain waits for them. If they are too late
        // for rain to come and go before the next change, it stays dry.
        if (_rain > 0) then {
            private _latestStart = _nextChange - 2 * RPG_weatherTransitionSeconds;
            waitUntil {
                sleep 10;
                overcast >= RPG_weatherRainStartOvercast || {time > _latestStart}
            };
            if (overcast >= RPG_weatherRainStartOvercast) then {
                RPG_weatherTransitionSeconds setRain _rain;
                sleep RPG_weatherTransitionSeconds;
            };
        };

        // Rain fades out again before the next change. In dry weather this keeps the engine from
        // adding its own rain.
        private _holdSeconds = (_nextChange - time) max 60;
        _holdSeconds setRain 0;
        sleep _holdSeconds;
    };
};
