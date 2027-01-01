// Server, scheduled: sets up "Urgent Medicine", a delivery against the clock. Too late still counts, for half
// the money and no goodwill. Returns "" or the voice line ID of a failure.
params ["_giver", "_questId"];

RPG_civilianMedicineDistance params ["_minimumDistance", "_maximumDistance"];
private _spot = [_giver, _maximumDistance, _minimumDistance] call RPG_fnc_findCivilianQuestPosition;
if (_spot isEqualTo []) exitWith {"fail_location"};
_spot params ["_position", "_direction"];

private _name = selectRandom RPG_civilianNames;
private _patient = [_questId, _position, _direction, _name] call RPG_fnc_spawnQuestCivilian;
private _minutes = ceil ((60 + (_giver distance2D _position) / RPG_civilianMedicineSpeed) / 60);
private _deadline = time + _minutes * 60;

[
    _patient,
    _questId,
    "medicine",
    "Here is your medicine.",
    {
        params ["_patient", "_player", "_args"];
        _args params ["_giver", "_questId", "_deadline"];
        private _isLate = time > _deadline;
        [_patient, ["medicine_done", "medicine_late"] select _isLate] call RPG_fnc_civilianSay;
        [_player] call RPG_fnc_endDialogue;
        if (_isLate) then {
            private _money = (RPG_civilianQuestRewards get "medicine") select 1;
            [_giver, _questId, _player, _money / 2, 0] call RPG_fnc_finishCivilianQuest;
        } else {
            [_giver, _questId, _player] call RPG_fnc_finishCivilianQuest;
        };
    },
    [_giver, _questId, _deadline]
] call RPG_fnc_addQuestDialogueTopic;

// The objective shows the time left at the start, at half time and in the last minute.
[_questId, _name, _position, _minutes, _deadline] spawn {
    params ["_questId", "_name", "_position", "_minutes", "_deadline"];
    private _steps = [_minutes, ceil (_minutes / 2), 1, 0];
    private _shownMinutes = -1;
    while {_steps isNotEqualTo [] && {([_questId] call RPG_fnc_getQuestStatus) isEqualTo "active"}} do {
        if (_deadline - time <= (_steps select 0) * 60) then {
            private _left = _steps deleteAt 0;
            if (_left isEqualTo _shownMinutes) then {continue};
            _shownMinutes = _left;
            private _timeText = if (_left > 0) then {format ["%1 min left", _left]} else {"late"};
            [
                _questId,
                format ["Bring the medicine to %1 in time. If you are late, you get half the money.", _name],
                _position,
                format ["Urgent Medicine (%1)", _timeText]
            ] call RPG_fnc_setCivilianQuestTask;
        };
        sleep 1;
    };
};

[_giver, format ["His name is %1. Get there within %2 minutes. You had better drive.", _name, _minutes]] call RPG_fnc_dialogueSay;
""
