// Server convenience: explicitly attaches a supplied list of quest IDs to one object.
// It does not discover or offer every available quest. The author chooses both the
// source and the IDs. Use fn_addQuestOfferTopic for one custom-labeled quest.
//   [_source, ["quest_id_a", "quest_id_b"], true] call RPG_fnc_registerQuestGiver
// Registering again replaces that source's earlier quest topics.
params [
    ["_giver", objNull, [objNull]],
    ["_questIds", [], [[]]],
    ["_allowDecline", true, [true]]
];

if (!isServer) exitWith {
    [false, "Quest givers can only be registered by the server."]
};
if (isNull _giver || {isPlayer _giver}) exitWith {
    diag_log "[RPG] Rejected quest giver registration for a null or player object.";
    [false, "A quest source must be a non-player object or unit."]
};
if (isNil "RPG_questDefinitions") exitWith {
    [_giver, _questIds, _allowDecline] spawn {
        params ["_giver", "_questIds", "_allowDecline"];
        private _deadline = diag_tickTime + 30;
        waitUntil {
            sleep 0.1;
            isNull _giver ||
            {!isNil "RPG_questDefinitions"} ||
            {diag_tickTime >= _deadline}
        };
        if (isNull _giver) exitWith {};
        if (isNil "RPG_questDefinitions") exitWith {
            diag_log "[RPG] Quest giver registration timed out waiting for quest definitions.";
        };
        [_giver, _questIds, _allowDecline] call RPG_fnc_registerQuestGiver;
    };
    [true, "Quest giver registration deferred until quest definitions load."]
};

private _invalidQuestIndex = _questIds findIf {
    private _requestedQuestId = _x;
    !(_requestedQuestId isEqualType "") ||
    {
        (RPG_questDefinitions findIf {
            (_x select 0) isEqualTo _requestedQuestId
        }) < 0
    }
};
if (_invalidQuestIndex >= 0) exitWith {
    diag_log format [
        "[RPG] Rejected quest giver registration with unknown quest '%1'.",
        _questIds select _invalidQuestIndex
    ];
    [false, format ["Unknown quest '%1'.", _questIds select _invalidQuestIndex]]
};

{
    if ((_x select 0) find "quest:" == 0) then {
        [_giver, _x select 0] call RPG_fnc_removeDialogueTopic;
    };
} forEach (_giver getVariable ["RPG_dialogueTopics", []]);

private _uniqueQuestIds = _questIds arrayIntersect _questIds;
{
    private _questId = _x;
    [_giver, _questId, "", _allowDecline] call RPG_fnc_addQuestOfferTopic;
} forEach _uniqueQuestIds;

[] call RPG_fnc_refreshQuestOfferMarkers;
[true, count _uniqueQuestIds]
