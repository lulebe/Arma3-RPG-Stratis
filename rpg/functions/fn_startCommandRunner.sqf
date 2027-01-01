// Runs SQF files that are added to debug_commands\ (mission folder) while the game runs, and writes the results to
// the RPT log. Only for tests: nothing in the mission calls this function. The host switches it on in the debug
// console. How to use it: "Running commands in the game" in AGENTS.md.
if (!isServer) exitWith {"Only the host can switch on the command runner."};
if (!isNil "RPG_commandRunner" && {!scriptDone RPG_commandRunner}) exitWith {"The command runner is already on."};

// uiNamespace is not part of a savegame, so loading one after a restart of the game does not bring the runner back.
uiNamespace setVariable ["RPG_commandRunnerOn", true];

RPG_commandRunner = [] spawn {
    // For a while, the game does not see a file that was missing before, and locks files it has read. So each
    // file name is checked only once: every 5 seconds the runner looks for a file named after the current UTC time.
    private _getName = {
        systemTimeUTC params ["_year", "_month", "_day", "_hour", "_minute", "_second"];
        format ["%1-%2-%3_%4-%5-%6", _year, _month, _day, _hour, _minute, _second - _second % 5]
    };
    private _lastName = call _getName;
    diag_log text format ["[RPG command] runner on at %1", _lastName];

    while {uiNamespace getVariable ["RPG_commandRunnerOn", false]} do {
        uiSleep 0.5; // real time, so it also works while the game is paused
        private _name = call _getName;
        if (_name isNotEqualTo _lastName) then {
            _lastName = _name;
            private _file = format ["debug_commands\%1.sqf", _name];
            if (fileExists _file) then {
                diag_log text format ["[RPG command] START %1", _name];

                // In its own script, so that a command may wait and its errors do not stop the runner.
                private _command = [compile preprocessFileLineNumbers _file] spawn {
                    params ["_code"];
                    private _result = [] call _code;
                    private _output = if (isNil "_result") then {"nothing"} else {str _result};
                    // A log line ends at 1044 characters.
                    for "_i" from 0 to (count _output - 1) step 900 do {
                        diag_log text format ["[RPG command] RESULT %1", _output select [_i, 900]];
                    };
                };
                [_name, _command] spawn {
                    params ["_name", "_command"];
                    waitUntil {uiSleep 0.1; scriptDone _command};
                    diag_log text format ["[RPG command] END %1", _name];
                };
            };
        };
    };
};

"The command runner is on until this mission ends."
