// Server: interaction handler of a home bed. Blacks out every player's screen, skips
// time to the chosen hour and changes the weather. Runs scheduled.
//   _option : one record of RPG_sleepOptions.
params [["_bed", objNull], ["_player", objNull], ["_option", []]];

if (!isServer || {isNull _bed} || {isNull _player} || {_option isEqualTo []}) exitWith {};
if !(RPG_ownedHomes getOrDefault [_bed getVariable ["RPG_homeTerminalId", ""], false]) exitWith {};
if (missionNamespace getVariable ["RPG_sleepInProgress", false]) exitWith {};
RPG_sleepInProgress = true;

_option params ["_hour", "", "_timeText", "_fogChance", "_moodyChance"];
private _sleepers = allPlayers select {alive _x};

// Everyone sleeps at once, so nobody may be in a situation that a blackout would ruin.
private _refusal = "";
{
    private _vehicle = objectParent _x;
    if (_x getVariable ["RPG_isDowned", false]) exitWith {
        _refusal = "You cannot sleep while a player is downed.";
    };
    if ((_x getVariable ["RPG_dialogueSession", 0]) isEqualType createHashMap) exitWith {
        _refusal = "You cannot sleep while a player is in a conversation.";
    };
    if (
        !isNull _vehicle &&
        {abs (speed _vehicle) > 1 || {_vehicle isKindOf "Air" && {!isTouchingGround _vehicle}}}
    ) exitWith {
        _refusal = "You cannot sleep while a player is in a moving vehicle.";
    };
} forEach _sleepers;
if (_refusal isNotEqualTo "") exitWith {
    RPG_sleepInProgress = false;
    [_refusal] remoteExecCall ["RPG_fnc_homeTerminalResult", _player];
};

// The dialogue protection also fits here: no damage, ignored by enemies.
{[_x, true] call RPG_fnc_protectDialogueUnit} forEach _sleepers;
[_timeText] remoteExecCall ["RPG_fnc_showSleepScreen", 0];
sleep (RPG_sleepFadeSeconds + 1);

private _hours = (_hour - dayTime + 24) % 24;
// Less than a minute away means it is that hour already, so sleep a whole day.
if (_hours < 1 / 60) then {_hours = _hours + 24};
private _date = date;
_date set [3, round (dayTime + _hours)]; // 24 or more is the next day, setDate allows that
_date set [4, 0];
// Also stops a gradual change that is still running.
call RPG_fnc_startWeatherCycle;

([_moodyChance] call RPG_fnc_pickWeather) params ["_overcast", "_rain", "_wind"];
private _isFoggy = random 1 < _fogChance;
private _fog = [0, 0, 0];
if (_isFoggy) then {
    RPG_sleepFogDensity params ["_minimum", "_maximum"];
    _fog = [_minimum + random (_maximum - _minimum), RPG_sleepFogDecay, 0];
};

// Visible clouds do not reliably follow an instant change, which can leave rain under a blue
// sky. They follow a day-long change while that day is skipped, so go back a day first.
skipTime (_hours - 24);
86400 setOvercast _overcast;
skipTime 24;
// In multiplayer skipTime alone does not change the time, so set it on every machine.
[_date] remoteExecCall ["setDate", 0];
// Only after the skip: a fog change stops a cloud change that is still running.
0 setRain _rain;
0 setFog _fog;
setWind [_wind select 0, _wind select 1, true];
forceWeatherChange;

sleep (RPG_sleepHoldSeconds + RPG_sleepFadeSeconds - 1);
{[_x, false] call RPG_fnc_protectDialogueUnit} forEach (_sleepers select {!isNull _x});
// Morning fog and rain end by themselves before the next gradual change.
if (_isFoggy) then {RPG_sleepFogLiftSeconds setFog 0};
// In dry weather this keeps the engine from adding its own rain.
private _rainFadeSeconds = if (_rain > 0) then {1200 + random 2400} else {RPG_weatherIntervalSeconds};
_rainFadeSeconds setRain 0;
RPG_sleepInProgress = false;
