// Server, scheduled: sets up "The Buried Suitcase". A metal detector beeps faster the closer a player on foot is.
// Who finds the suitcase brings it back, or keeps the money in it. Returns "" or the voice line ID of a failure.
params ["_giver", "_questId"];

RPG_civilianSuitcaseDistance params ["_minimumDistance", "_maximumDistance"];
private _position = [];
for "_i" from 1 to 60 do {
    private _candidate = (_giver getPos [_minimumDistance + random (_maximumDistance - _minimumDistance), random 360])
        findEmptyPosition [0, 15, "C_man_1"];
    if (
        _candidate isNotEqualTo [] &&
        {[_candidate] call RPG_fnc_isCivilianQuestSpot} &&
        {!isOnRoad _candidate} &&
        {(surfaceNormal _candidate) select 2 > 0.85} &&
        {(nearestTerrainObjects [_candidate, ["BUILDING", "HOUSE"], 15, false, true]) isEqualTo []}
    ) exitWith {_position = _candidate};
};
if (_position isEqualTo []) exitWith {"fail_location"};

private _centre = _position getPos [random (RPG_civilianDetectorRange * 0.8), random 360];
[_questId, _centre, "", RPG_civilianDetectorRange] call RPG_fnc_addCivilianQuestMarker;
[
    _questId,
    "Walk through the marked area. The metal detector beeps faster the closer you are to the suitcase.",
    _centre
] call RPG_fnc_setCivilianQuestTask;

[_giver, _questId, _position] spawn {
    params ["_giver", "_questId", "_position"];
    private _isFound = false;
    while {!_isFound && {([_questId] call RPG_fnc_getQuestStatus) isEqualTo "active"}} do {
        // Every player has the detector, but only the one closest to the suitcase makes it beep.
        private _searchers = allPlayers select {alive _x && {isNull objectParent _x}};
        private _distances = _searchers apply {_x distance2D _position};
        private _distance = if (_distances isEqualTo []) then {1e6} else {selectMin _distances};
        if (_distance > RPG_civilianDetectorRange) then {
            sleep 1;
            continue;
        };
        if (_distance <= 2.5) then {
            _isFound = true;
        } else {
            private _searcher = _searchers select (_distances find _distance);
            private _share = _distance / RPG_civilianDetectorRange;
            playSound3D ["A3\Sounds_F\sfx\blip1.wss", _searcher, false, getPosASL _searcher, 2, 1.3 - 0.4 * _share, 25];
            sleep (0.2 + 1.8 * _share);
        };
    };
    if (!_isFound) exitWith {};

    private _suitcase = createVehicle ["Land_Suitcase_F", _position, [], 0, "CAN_COLLIDE"];
    _suitcase setPosATL _position;
    _suitcase setVectorUp (surfaceNormal _position);
    ((RPG_runtimeQuestAssets get format ["%1:runtime", _questId]) select 0) pushBack _suitcase;
    [
        _suitcase,
        "civilianquest:suitcase",
        "Dig out the suitcase",
        {
            params ["_suitcase", "_player", "_args"];
            _args params ["_giver", "_questId"];
            // Two players can finish digging at the same time.
            if (isNull _suitcase) exitWith {};
            [_suitcase, "civilianquest:suitcase"] call RPG_fnc_removeInteractionOption;
            deleteVehicle _suitcase;
            ["SUITCASE FOUND", format ["Old letters, %1 CR", RPG_civilianSuitcaseMoney], RPG_skillIcons get "scavenger"]
                call RPG_fnc_showNoticeToAll;
            [
                _questId,
                "Old letters and a bundle of money are in the suitcase. Bring it back.",
                getPosATL _giver
            ] call RPG_fnc_setCivilianQuestTask;

            [
                _giver,
                _questId,
                "suitcase",
                "About the suitcase...",
                {
                    params ["_giver", "_player", "_args"];
                    _args params ["_questId"];
                    switch ([_player, [
                        ["give", "Here it is. Everything is still in it."],
                        ["keep", "I found nothing."],
                        ["later", "I am still looking."]
                    ]] call RPG_fnc_dialogueAsk) do {
                        case "give": {
                            [_giver, "suitcase_give"] call RPG_fnc_civilianSay;
                            [_player] call RPG_fnc_endDialogue;
                            [_giver, _questId, _player] call RPG_fnc_finishCivilianQuest;
                        };
                        case "keep": {
                            [_giver, "suitcase_keep"] call RPG_fnc_civilianSay;
                            [_player] call RPG_fnc_endDialogue;
                            [_giver, _questId, _player, RPG_civilianSuitcaseMoney, 0] call RPG_fnc_finishCivilianQuest;
                        };
                    };
                },
                [_questId]
            ] call RPG_fnc_addQuestDialogueTopic;
        },
        [_giver, _questId],
        0,
        2
    ] call RPG_fnc_addInteractionOption;
};
""
