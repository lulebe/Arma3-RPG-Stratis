// Server: one maintenance pass over tracked ambient civilians. Removes far or
// invalid ones, clears markers on dead ones, and sends idle wanderers onward.
private _centers = call RPG_fnc_getCivilianCenters;

{
    private _civilian = _x;
    private _inDialogue = !isNull _civilian && {(_civilian getVariable ["RPG_dialogueSession", 0]) isEqualType createHashMap};
    private _remove = isNull _civilian || {!alive _civilian} || {
        !(_civilian getVariable ["RPG_civilianPersistent", false]) &&
        {!_inDialogue} &&
        {(_centers findIf {(_x distance2D _civilian) <= RPG_civilianDespawnDistance}) < 0}
    };

    if (_remove) then {
        if (!isNull _civilian) then {
            private _activeQuestId = _civilian getVariable ["RPG_civilianQuestActiveId", ""];
            if (_activeQuestId isNotEqualTo "") then {
                [_civilian, _activeQuestId, "quest giver lost"] call RPG_fnc_failCivilianQuest;
            };
            [_civilian] call RPG_fnc_removeInteractionMarker;
            deleteVehicle _civilian;
        };
        RPG_civilians set [_forEachIndex, objNull];
    } else {
        if (!alive _civilian && {_civilian getVariable ["RPG_civilianOffersQuest", false]}) then {
            _civilian setVariable ["RPG_civilianOffersQuest", false, true];
            [_civilian] call RPG_fnc_removeInteractionMarker;
            [_civilian, "civilianquest:work"] call RPG_fnc_removeDialogueTopic;
        };

        if (
            alive _civilian &&
            {_civilian getVariable ["RPG_civilianOffersQuest", false]} &&
            {!(_civilian getVariable ["RPG_civilianQuestActive", false])}
        ) then {
            private _topics = _civilian getVariable ["RPG_dialogueTopics", []];
            private _workTopicIndex = _topics findIf {(_x select 0) isEqualTo "civilianquest:work"};
            if (_workTopicIndex < 0) then {
                [_civilian] call RPG_fnc_registerCivilianQuestGiver;
            };
        };

        if (alive _civilian && {!_inDialogue} && {_civilian getVariable ["RPG_civilianWander", false]}) then {
            if (_civilian getVariable ["RPG_civilianMoving", false]) then {
                if (
                    moveToCompleted _civilian ||
                    {moveToFailed _civilian} ||
                    {time >= (_civilian getVariable ["RPG_civilianDeadline", 0])}
                ) then {
                    _civilian setVariable ["RPG_civilianMoving", false];
                    _civilian setVariable [
                        "RPG_civilianNextMove",
                        time + RPG_civilianWaitMin + random (RPG_civilianWaitMax - RPG_civilianWaitMin)
                    ];
                };
            } else {
                if (time >= (_civilian getVariable ["RPG_civilianNextMove", 0])) then {
                    private _houses = (nearestTerrainObjects [
                        _civilian, ["BUILDING", "HOUSE"], RPG_civilianWanderRadius, false, true
                    ]) select {
                        private _house = _x;
                        (_house distance2D _civilian) > 20 &&
                        {(RPG_civilianNoSpawnMarkers findIf {_house inArea _x}) < 0}
                    };
                    private _target = [];
                    if (_houses isNotEqualTo []) then {
                        private _house = selectRandom _houses;
                        _target = (_house getPos [random [5, 8, 12], random 360])
                            findEmptyPosition [0, 8, "C_man_1"];
                    };
                    if (
                        _target isNotEqualTo [] &&
                        {(RPG_civilianNoSpawnMarkers findIf {_target inArea _x}) >= 0}
                    ) then {
                        _target = [];
                    };
                    if (_target isNotEqualTo []) then {
                        _civilian moveTo _target;
                        _civilian setVariable ["RPG_civilianMoving", true];
                        _civilian setVariable [
                            "RPG_civilianDeadline",
                            time + 20 + ((_civilian distance2D _target) / 1.0)
                        ];
                    } else {
                        _civilian setVariable ["RPG_civilianNextMove", time + 10];
                    };
                };
            };
        };
    };
} forEach RPG_civilians;

RPG_civilians = RPG_civilians select {!isNull _x};
