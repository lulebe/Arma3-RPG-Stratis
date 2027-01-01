// Server: starts a runtime civilian quest and creates only that quest's small set of assets.
params [["_questId", ""], ["_giver", objNull], ["_player", objNull], ["_type", ""]];

if (!isServer || {_questId isEqualTo ""} || {isNull _giver}) exitWith {
    [false, "The civilian quest could not be started."]
};

private _result = [_questId, _player] call RPG_fnc_startQuest;
if !(_result select 0) exitWith {_result};

[_giver] call RPG_fnc_persistCivilian;
_giver setVariable ["RPG_civilianQuestActive", true];
_giver setVariable ["RPG_civilianQuestActiveId", _questId];
// Each civilian gives only one quest.
_giver setVariable ["RPG_civilianOffersQuest", false, true];
[_giver, "civilianquest:work"] call RPG_fnc_removeDialogueTopic;

private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
private _name = (RPG_questDefinitions select _definitionIndex) select 1;
private _briefing = (RPG_questDefinitions select _definitionIndex) select 10;
private _taskId = format ["task:%1", _questId];
private _setupFailed = false;
private _setupMessage = "";
private _objects = [];
private _triggers = [];
private _stateKey = format ["%1:runtime", _questId];
RPG_runtimeQuestAssets set [_stateKey, [_objects, [], _triggers, [], [], []]];

[
    _giver,
    _questId,
    "status",
    "Ask about the task",
    {
        params ["_giver", "_player", "_args"];
        _args params ["_questId", "_type"];
        private _checkpoint = RPG_questCheckpoints getOrDefault [_questId, ["offered", []]];
        private _stage = _checkpoint select 0;
        private _lineId = if (_stage isEqualTo "collected") then {"status_bag_return"} else {
            if (_type isEqualTo "bag") then {"status_bag_search"} else {format ["status_%1", _type]}
        };
        [_giver, _lineId] call RPG_fnc_civilianSay;
        [_player] call RPG_fnc_endDialogue;
    },
    [_questId, _type]
] call RPG_fnc_addQuestDialogueTopic;

[
    _giver,
    _questId,
    "cancel",
    "Cancel this errand",
    {
        params ["_giver", "_player", "_args"];
        _args params ["_questId"];
        private _picked = [_player, [
            ["keep", "Keep working"],
            ["cancel", "Cancel the quest"]
        ], "Do you want to stop this errand?"] call RPG_fnc_dialogueAsk;
        if (_picked isEqualTo "cancel") then {
            [_questId, _player, true] call RPG_fnc_cancelActiveQuest;
            [_giver, "cancel"] call RPG_fnc_civilianSay;
        };
        [_player] call RPG_fnc_endDialogue;
    },
    [_questId]
] call RPG_fnc_addQuestDialogueTopic;

[_questId, "offered", [_type]] call RPG_fnc_setQuestCheckpoint;

switch (_type) do {
    case "donate": {
        [
            _giver,
            _questId,
            "donate",
            format ["Give %1 credits", RPG_civilianQuestDonateAmount],
            {
                params ["_giver", "_player", "_questId"];
                private _characterId = [_player] call RPG_fnc_getCharacterId;
                private _record = RPG_characterStates getOrDefault [_characterId, [] call RPG_fnc_characterRecordNew];
                if (([_record, "money", 0] call RPG_fnc_characterRecordGet) < RPG_civilianQuestDonateAmount) exitWith {
                    [_giver, "fail_money"] call RPG_fnc_civilianSay;
                };
                [_characterId, -RPG_civilianQuestDonateAmount] call RPG_fnc_adjustMoney;
                [_player] call RPG_fnc_endDialogue;
                [_giver, _questId, _player] call RPG_fnc_finishCivilianQuest;
            },
            _questId
        ] call RPG_fnc_addQuestDialogueTopic;
        [
            _taskId,
            _name,
            format ["Give the civilian %1 credits for a neighbour in trouble.", RPG_civilianQuestDonateAmount],
            "assigned",
            getPosATL _giver,
            "campaign",
            ""
        ] call RPG_fnc_setTask;
    };
    case "message": {
        private _positionData = [_giver, 250, 35] call RPG_fnc_findCivilianQuestPosition;
        if (_positionData isEqualTo []) exitWith {
            [_giver, _questId, "no message target"] call RPG_fnc_cancelCivilianQuest;
            _setupFailed = true;
            _setupMessage = "fail_location";
        };
        if (_setupFailed) exitWith {};

        private _position = _positionData select 0;
        private _direction = _positionData select 1;
        private _classes = RPG_civilianClasses select {
            isClass (configFile >> "CfgVehicles" >> _x)
        };
        if (_classes isEqualTo []) exitWith {
            [_giver, _questId, "no message civilian class"] call RPG_fnc_cancelCivilianQuest;
            _setupFailed = true;
            _setupMessage = "fail_person";
        };
        if (_setupFailed) exitWith {};

        private _target = createAgent [selectRandom _classes, _position, [], 0, "CAN_COLLIDE"];
        _target setDir _direction;
        _target setBehaviour "CARELESS";
        _target setSpeedMode "LIMITED";
        _target forceWalk true;
        _target setVariable ["RPG_civilianQuestId", _questId];
        _target setVariable ["RPG_civilianQuestGiver", _giver];
        _target allowDamage false;
        _target setCaptive true;
        removeAllWeapons _target;
        {
            _target disableAI _x;
        } forEach [
            "TARGET", "AUTOTARGET", "AUTOCOMBAT", "SUPPRESSION", "COVER",
            "CHECKVISIBLE", "FSM", "AIMINGERROR", "WEAPONAIM"
        ];

        [
            _target,
            "civilianquest:message",
            "Deliver the message",
            {
                params ["_target", "_player", "_args"];
                _args params ["_questId", "_giver"];
                [_target, "message_delivered"] call RPG_fnc_civilianSay;
                // Before the conversation ends, so that nobody can start another one.
                [_target, _questId, "civilianquest:message"] call RPG_fnc_removeQuestDialogueTopic;
                [_player] call RPG_fnc_endDialogue;

                // Finishing the quest deletes its objects at once, but this person walks off first.
                private _assets = RPG_runtimeQuestAssets getOrDefault [format ["%1:runtime", _questId], []];
                if (_assets isNotEqualTo []) then {
                    _assets set [0, (_assets select 0) - [_target]];
                };
                [_giver, _questId, _player] call RPG_fnc_finishCivilianQuest;

                // Or it could turn them back to their old direction while they walk.
                terminate (_target getVariable ["RPG_dialogueFaceThread", scriptNull]);
                for "_i" from 1 to 12 do {
                    // Farther than they get in that time, so they do not stop on the way.
                    private _destination = (_target getPos [RPG_civilianLeaveSeconds * 3, random 360])
                        findEmptyPosition [0, 15, "C_man_1"];
                    if (_destination isNotEqualTo [] && {!surfaceIsWater _destination}) exitWith {
                        _target moveTo _destination;
                    };
                };
                sleep RPG_civilianLeaveSeconds;
                deleteVehicle _target;
            },
            [_questId, _giver],
            {true},
            _questId
        ] call RPG_fnc_addDialogueTopic;

        _objects pushBack _target;
        [_taskId, _name, _briefing, "assigned", _position, "campaign", ""] call RPG_fnc_setTask;
    };
    case "bag": {
        private _positionData = [_giver, 180, 35] call RPG_fnc_findCivilianQuestPosition;
        if (_positionData isEqualTo []) exitWith {
            [_giver, _questId, "no bag location"] call RPG_fnc_cancelCivilianQuest;
            _setupFailed = true;
            _setupMessage = "fail_location";
        };
        if (_setupFailed) exitWith {};

        private _position = _positionData select 0;
        private _bag = createVehicle ["Land_Suitcase_F", _position, [], 0, "CAN_COLLIDE"];
        _bag setPosATL _position;
        _bag setVectorUp (surfaceNormal _position);
        _objects pushBack _bag;

        [
            _bag,
            "civilianquest:bag",
            "Search the dropped bag",
            {
                params ["_bag", "_player", "_args"];
                _args params ["_giver", "_questId"];
                if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {};
                [_bag, "civilianquest:bag"] call RPG_fnc_removeInteractionOption;
                [_bag] call RPG_fnc_removeInteractionMarker;
                [_questId, "collected", []] call RPG_fnc_setQuestCheckpoint;

                private _taskId = format ["task:%1", _questId];
                private _task = RPG_taskRecords getOrDefault [_taskId, []];
                if (_task isNotEqualTo []) then {
                    [_taskId, _task select 0, "Bring the dropped bag back to the civilian.", "assigned", getPosATL _giver, "campaign", ""] call RPG_fnc_setTask;
                };

                [
                    _giver,
                    _questId,
                    "bag-return",
                    "Return the dropped bag",
                    {
                        params ["_giver", "_player", "_args"];
                        _args params ["_questId"];
                        [_giver, "bag_done"] call RPG_fnc_civilianSay;
                        [_player] call RPG_fnc_endDialogue;
                        [_giver, _questId, _player] call RPG_fnc_finishCivilianQuest;
                    },
                    [_questId]
                ] call RPG_fnc_addQuestDialogueTopic;
                deleteVehicle _bag;
            },
            [_giver, _questId]
        ] call RPG_fnc_addInteractionOption;

        [_taskId, _name, _briefing, "assigned", _position, "campaign", ""] call RPG_fnc_setTask;
    };
    case "scout": {
        private _positionData = [_giver, 200, 35] call RPG_fnc_findCivilianQuestPosition;
        if (_positionData isEqualTo []) exitWith {
            [_giver, _questId, "no scout location"] call RPG_fnc_cancelCivilianQuest;
            _setupFailed = true;
            _setupMessage = "fail_location";
        };
        if (_setupFailed) exitWith {};

        private _position = _positionData select 0;
        private _landmark = createVehicle ["Sign_Sphere25cm_F", _position, [], 0, "CAN_COLLIDE"];
        private _sphereHeight = (_position select 2) + 0.55;
        _landmark setPosATL [_position select 0, _position select 1, _sphereHeight];
        _landmark setObjectTextureGlobal [
            0,
            "#(argb,8,8,3)color(1,0.8,0.1,1,co)"
        ];
        _landmark enableSimulationGlobal false;
        _objects pushBack _landmark;

        private _trigger = createTrigger ["EmptyDetectorAreaR50", _position, true];
        _trigger setPosATL _position;
        _trigger setTriggerArea [12, 12, 0, false, -1];
        _trigger setTriggerActivation ["ANYPLAYER", "PRESENT", false];
        _trigger setVariable ["RPG_civilianQuestGiver", _giver];
        _trigger setVariable ["RPG_civilianQuestId", _questId];
        _trigger setTriggerStatements [
            "this",
            "
                private _giver = thisTrigger getVariable ['RPG_civilianQuestGiver', objNull];
                private _questId = thisTrigger getVariable ['RPG_civilianQuestId', ''];
                private _players = thisList select {isPlayer _x && {alive _x}};
                if (!isNull _giver && {_questId isNotEqualTo ''} && {_players isNotEqualTo []}) then {
                    private _player = _players select 0;
                    [_giver, 'scout_done', _player] call RPG_fnc_civilianSay;
                    [_giver, _questId, _player] call RPG_fnc_finishCivilianQuest;
                };
            ",
            ""
        ];
        _triggers pushBack _trigger;

        [_taskId, _name, _briefing, "assigned", _position, "campaign", ""] call RPG_fnc_setTask;
    };
    // These return the voice line ID of a failure, or "".
    case "relative": {_setupMessage = [_giver, _questId] call RPG_fnc_startRelativeQuest};
    case "witness": {_setupMessage = [_giver, _questId] call RPG_fnc_startWitnessQuest};
    case "dispute": {_setupMessage = [_giver, _questId] call RPG_fnc_startDisputeQuest};
    case "escort": {_setupMessage = [_giver, _questId] call RPG_fnc_startEscortQuest};
    case "medicine": {_setupMessage = [_giver, _questId] call RPG_fnc_startMedicineQuest};
    case "suitcase": {_setupMessage = [_giver, _questId] call RPG_fnc_startSuitcaseQuest};
    case "car": {_setupMessage = [_giver, _questId] call RPG_fnc_startCarQuest};
};
if (!_setupFailed && {_setupMessage isNotEqualTo ""}) then {
    [_giver, _questId, _setupMessage] call RPG_fnc_cancelCivilianQuest;
    _setupFailed = true;
};

[] call RPG_fnc_markCampaignDirty;
if (_setupFailed) then {
    // Nothing was started, so players can ask again.
    _giver setVariable ["RPG_civilianOffersQuest", true, true];
    [false, _setupMessage]
} else {
    // A player can cancel the quest while the giver is still talking.
    if (([_questId] call RPG_fnc_getQuestStatus) isEqualTo "active") then {
        [_questId, "active", _name] call RPG_fnc_announceQuest;
    };
    [true, _name]
};
