// Server: picks random weather. Returns [overcast, rain, [windX, windY]].
//   _moodyChance : chance of moody clouds, 0 to 1. Only moody weather can bring rain.
params [["_moodyChance", RPG_weatherMoodyChance]];

private _overcastRange = RPG_weatherFairOvercast;
private _rain = 0;
if (random 1 < _moodyChance) then {
    _overcastRange = RPG_weatherMoodyOvercast;
    if (random 1 < RPG_weatherRainChance) then {
        _overcastRange = RPG_weatherRainOvercast;
        _rain = 0.1 + random (RPG_weatherRainMax - 0.1);
    };
};
_overcastRange params ["_minimum", "_maximum"];
private _overcast = _minimum + random (_maximum - _minimum);
private _windSpeed = random RPG_weatherWindMax;
private _windDirection = random 360;

[_overcast, _rain, [_windSpeed * sin _windDirection, _windSpeed * cos _windDirection]]
