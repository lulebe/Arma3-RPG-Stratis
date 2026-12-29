// Every machine: moves a speaker's lips and lets them gesture for as long as a line lasts. The server
// calls it for every line (RPG_fnc_dialogueSay, RPG_fnc_ambientSay) with remoteExecCall to all.
//   _duration : seconds the line lasts. A new line replaces the one before; 0 stops at once.
// Lips move only on the machine that runs setRandomLip, so everyone does that. Movements are played
// where the speaker is local, and the engine shows them to everyone.
// An unarmed speaker who stands still gets a talking animation of the whole body
// (RPG_talkAnimations). They stand still until the line is over.
// Anyone who is armed, kneels or walks gets a gesture of the upper body (RPG_talkGestures).
// Players and people in any other pose (sitting, in a vehicle, hands up, special animations) or with
// their simulation off get neither.
params [["_speaker", objNull], ["_duration", 0]];

if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};
if !(_speaker isKindOf "CAManBase") exitWith {};

terminate (_speaker getVariable ["RPG_talkThread", scriptNull]);
private _thread = [_speaker, _duration] spawn {
    params ["_speaker", "_duration"];

    private _talkAnimations = RPG_talkAnimations apply {toLowerANSI _x};
    private _isMovable = {
        local _speaker &&
        {alive _speaker} &&
        {!isPlayer _speaker} &&
        {isNull objectParent _speaker} &&
        {simulationEnabled _speaker}
    };
    // Starts the next movement if the speaker is in a pose that allows one.
    private _move = {
        private _animation = toLowerANSI animationState _speaker;
        private _isTalking = _animation in _talkAnimations;
        // Let a talking animation play to its end.
        if (_isTalking && {(_speaker getUnitMovesInfo 0) < 0.95}) exitWith {};

        // Idle movements while standing or kneeling, or the plain stances and walks. Special poses
        // have other names or a suffix after "_".
        private _start = _animation select [0, 8];
        private _isPlainPose = _start in ["aidlperc", "aidlpknl"] ||
            {_start in ["amovperc", "amovpknl"] && {!("_" in _animation)} && {!("ssur" in _animation)}};
        if (!_isTalking && {!_isPlainPose}) exitWith {};

        if (_isTalking || {"percmstpsnonwnondnon" in _animation}) then {
            // Not the same one twice in a row, unless there is only one.
            private _last = _speaker getVariable ["RPG_lastTalkAnimation", ""];
            private _choices = _talkAnimations - [_last];
            if (_choices isEqualTo []) then {_choices = _talkAnimations};
            private _next = selectRandom _choices;
            _speaker setVariable ["RPG_lastTalkAnimation", _next];
            // From its beginning (0), blending in from the current pose (0) and keeping the head direction.
            _speaker switchMove [_next, 0, 0, false];
        } else {
            _speaker playActionNow selectRandom RPG_talkGestures;
        };
        RPG_talkGesturePause params ["_pauseMin", "_pauseMax"];
        _speaker setVariable ["RPG_nextTalkGesture", time + _pauseMin + random (_pauseMax - _pauseMin)];
    };

    private _endTime = time + _duration;
    if (_duration > 0) then {_speaker setRandomLip true};
    while {alive _speaker && {time < _endTime}} do {
        // The time of the next movement is kept between lines, so short lines do not cut each other's off.
        if (
            time >= (_speaker getVariable ["RPG_nextTalkGesture", 0]) &&
            {_endTime - time > 1.5} &&
            _isMovable
        ) then {
            call _move;
        };
        sleep 0.25;
    };

    // The next line usually follows at once and replaces this script, without a stop in between.
    if (_duration > 0) then {sleep 0.3};
    _speaker setRandomLip false;
    // Ends a movement that is still playing.
    if (call _isMovable) then {
        if ((toLowerANSI animationState _speaker) in _talkAnimations) then {
            _speaker switchMove ["AmovPercMstpSnonWnonDnon", 0, 0, false];
        } else {
            if (time < (_speaker getVariable ["RPG_nextTalkGesture", 0])) then {
                _speaker playActionNow "GestureEmpty";
            };
        };
    };
    _speaker setVariable ["RPG_nextTalkGesture", nil];
};
_speaker setVariable ["RPG_talkThread", _thread];
