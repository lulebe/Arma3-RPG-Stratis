// Server: picks random weather. Returns [overcast, rain, [windX, windY]].
private _overcast = random 1;
private _rain = 0;
if (_overcast > RPG_weatherRainOvercast && {random 1 < RPG_weatherRainChance}) then {
    _rain = 0.1 + random (RPG_weatherRainMax - 0.1);
};
private _windSpeed = random RPG_weatherWindMax;
private _windDirection = random 360;

[_overcast, _rain, [_windSpeed * sin _windDirection, _windSpeed * cos _windDirection]]
