// Client: queues a banner about a quest or one of its objectives. RPG_fnc_refreshQuestBanner draws it.
//   _state       : for a quest "active", "completed", "failed", "canceled" or "notStarted",
//                  for an objective "assigned", "updated", "succeeded", "failed" or "canceled".
//   _name        : name of the quest or title of the objective.
//   _details     : optional third line.
//   _isObjective : true for an objective.
params [["_questId", ""], ["_state", ""], ["_name", ""], ["_details", ""], ["_isObjective", false]];

if (!hasInterface) exitWith {};
if (isNil "RPG_questBanners") then {RPG_questBanners = []};

private _isMerged = false;
if (_isObjective) then {
    // A new objective goes on the banner of its new quest, or of the objective before it, if that is still there.
    private _index = if (_state isEqualTo "assigned") then {
        RPG_questBanners findIf {
            (_x get "questId") isEqualTo _questId &&
            {(_x get "state") in ["active", "succeeded"]} &&
            {(_x get "details") isEqualTo ""}
        }
    } else {
        -1
    };
    if (_index >= 0) then {
        _isMerged = true;
        private _banner = RPG_questBanners select _index;
        // Some quests have one objective with the same name.
        if ((_banner get "name") isNotEqualTo _name) then {
            private _label = ["Next: %1", "Objective: %1"] select ((_banner get "state") isEqualTo "active");
            _banner set ["details", format [_label, _name]];
            if ((_banner get "endTime") >= 0) then {_banner set ["endTime", time + (_banner get "seconds")]};
        };
    };
} else {
    // The start or end of a quest says more than the banners about its objectives.
    RPG_questBanners = RPG_questBanners select {(_x get "questId") isNotEqualTo _questId};
};
if (_isMerged) exitWith {};

// Heading, state whose colour it gets, and class in Arma's CfgNotifications for the sound.
(switch (_state) do {
    case "active": {["NEW %1", "active", "TaskAssigned"]};
    case "assigned": {["NEW %1", "assigned", "TaskAssigned"]};
    case "updated": {["%1 UPDATED", "assigned", "TaskUpdated"]};
    case "completed": {["%1 COMPLETED", "completed", ""]};
    case "succeeded": {["%1 DONE", "succeeded", "TaskSucceeded"]};
    case "failed": {["%1 FAILED", "failed", "TaskFailed"]};
    case "notStarted": {["%1 NOT STARTED", "failed", "TaskFailed"]};
    default {["%1 CANCELED", "canceled", "TaskCanceled"]};
}) params ["_heading", "_colorState", "_soundClass"];

private _subject = switch (true) do {
    case (_isObjective): {"OBJECTIVE"};
    case ((_questId find "civilian_") isEqualTo 0): {"ERRAND"};
    default {"OPERATION"};
};
private _sound = if (_state isEqualTo "completed") then {
    "RPG_questCompleted"
} else {
    getText (configFile >> "CfgNotifications" >> _soundClass >> "sound")
};

RPG_questBanners pushBack createHashMapFromArray [
    ["questId", _questId],
    ["state", _state],
    ["heading", format [_heading, _subject]],
    ["name", _name],
    ["details", _details],
    ["color", ([_colorState] call RPG_fnc_getQuestStateStyle) select 1],
    ["sound", _sound],
    ["seconds", [RPG_questBannerSeconds, RPG_objectiveBannerSeconds] select _isObjective],
    ["endTime", -1] // -1 while it waits
];
