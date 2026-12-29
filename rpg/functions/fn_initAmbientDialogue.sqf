// Server: starts the single loop that lets all speakers of RPG_fnc_registerAmbientDialogue talk
// and starts the speeches of RPG_fnc_registerAmbientSpeech.
if (!isServer) exitWith {};
if (isNil "RPG_ambientSpeakers") then {RPG_ambientSpeakers = []};
if (isNil "RPG_ambientSpeeches") then {RPG_ambientSpeeches = []};

[] spawn {
    while {true} do {
        sleep 1;
        // isNil runs the pass in one go: no speaker can be registered in the middle of it, and
        // RPG_fnc_ambientSay does not wait for its line.
        isNil {
            RPG_ambientSpeeches = RPG_ambientSpeeches select {alive _x};
            {
                private _speaker = _x;
                (_speaker getVariable "RPG_ambientSpeech") params ["_lines", "_distance", "_startDistance"];
                if (_distance < 0) then {_distance = RPG_ambientDialogueDistance};
                if (_startDistance < 0) then {_startDistance = _distance};

                if ((allPlayers findIf {(_x distance _speaker) <= _startDistance}) >= 0) then {
                    RPG_ambientSpeeches = RPG_ambientSpeeches - [_speaker];
                    // Its own thread, so that the lines follow each other without a gap.
                    private _thread = [_speaker, _lines, _distance] spawn {
                        params ["_speaker", "_lines", "_distance"];
                        {
                            // A conversation with the speaker interrupts the speech.
                            waitUntil {
                                !alive _speaker ||
                                {!((_speaker getVariable ["RPG_dialogueSession", 0]) isEqualType createHashMap)}
                            };
                            if (!alive _speaker) exitWith {};
                            private _line = if (_x isEqualType "") then {[_x]} else {_x};
                            _line params ["_text", ["_sound", ""], ["_duration", -1]];
                            [_speaker, _text, _sound, _duration, _distance] call RPG_fnc_ambientSay;
                        } forEach _lines;
                        _speaker setVariable ["RPG_ambientSpeech", nil];
                    };
                    _speaker setVariable ["RPG_ambientSpeechThread", _thread];
                };
            } forEach +RPG_ambientSpeeches;

            RPG_ambientSpeakers = RPG_ambientSpeakers select {alive _x};
            {
                private _speaker = _x;
                (_speaker getVariable "RPG_ambientDialogue") params ["_lines", "_distance", "_pause"];
                if (_distance < 0) then {_distance = RPG_ambientDialogueDistance};
                if (_pause isEqualTo []) then {_pause = RPG_ambientDialoguePause};

                // Someone who also has a speech gives that first.
                if (
                    time >= (_speaker getVariable ["RPG_ambientNextTime", 0]) &&
                    {isNil {_speaker getVariable "RPG_ambientSpeech"}} &&
                    {!((_speaker getVariable ["RPG_dialogueSession", 0]) isEqualType createHashMap)} &&
                    {(allPlayers findIf {(_x distance _speaker) <= _distance}) >= 0}
                ) then {
                    // Never the same line twice in a row, unless there is only one.
                    private _index = floor random count _lines;
                    if (_index isEqualTo (_speaker getVariable ["RPG_ambientLastIndex", -1])) then {
                        _index = (_index + 1) mod count _lines;
                    };
                    private _line = _lines select _index;
                    if (_line isEqualType "") then {_line = [_line]};
                    _line params ["_text", ["_sound", ""], ["_duration", -1]];
                    private _seconds = [_speaker, _text, _sound, _duration, _distance] call RPG_fnc_ambientSay;

                    _pause params ["_pauseMin", "_pauseMax"];
                    _speaker setVariable ["RPG_ambientLastIndex", _index];
                    _speaker setVariable [
                        "RPG_ambientNextTime",
                        time + _seconds + _pauseMin + random (_pauseMax - _pauseMin)
                    ];
                };
            } forEach RPG_ambientSpeakers;
        };
    };
};
