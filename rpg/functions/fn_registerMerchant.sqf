// Server: registers one merchant's vehicle and gear categories.
// [_merchant, ["vehicle_light", "gear_rifle", "gear_backpack"], "Quartermaster"]
// call RPG_fnc_registerMerchant
params [["_merchant", objNull], ["_categories", []], ["_label", "Merchant"], ["_civilian", -1]];

if (!isServer) exitWith {[false, "Merchants can only be registered by the server."]};
if (
    isNil "RPG_merchantCategoryDefinitions" ||
    {isNil "RPG_merchantUnlocks"} ||
    {isNil "RPG_questStatesLoaded"}
) exitWith {
    [_merchant, _categories, _label, _civilian] spawn {
        params ["_merchant", "_categories", "_label", "_civilian"];
        private _deadline = diag_tickTime + 30;
        waitUntil {
            sleep 0.1;
            isNull _merchant ||
            {
                !isNil "RPG_merchantCategoryDefinitions" &&
                {!isNil "RPG_merchantUnlocks"} &&
                {!isNil "RPG_questStatesLoaded"}
            } ||
            {diag_tickTime >= _deadline}
        };
        if (isNull _merchant) exitWith {};
        if (
            isNil "RPG_merchantCategoryDefinitions" ||
            {isNil "RPG_merchantUnlocks"} ||
            {isNil "RPG_questStatesLoaded"}
        ) exitWith {
            diag_log "[RPG] Merchant registration timed out waiting for merchant systems.";
        };
        [_merchant, _categories, _label, _civilian] call RPG_fnc_registerMerchant;
    };
    [true, "Merchant registration deferred."]
};
if (isNull _merchant || {!(_merchant isKindOf "CAManBase")} || {isPlayer _merchant}) exitWith {
    [false, "A merchant must be a non-player unit or agent."]
};

private _uniqueCategories = [];
{
    private _category = _x;
    if (
        (_category isEqualType "") &&
        {(RPG_merchantCategoryDefinitions findIf {(_x select 0) isEqualTo _category} >= 0)} &&
        {!(_category in _uniqueCategories)}
    ) then {
        _uniqueCategories pushBack _category;
    };
} forEach _categories;
if (_uniqueCategories isEqualTo []) exitWith {
    [_merchant, "merchant:vehicles"] call RPG_fnc_removeDialogueTopic;
    [_merchant, "merchant:gear"] call RPG_fnc_removeDialogueTopic;
    [_merchant] call RPG_fnc_updateNpcMarker;
    [false, "No valid merchant categories."]
};

_merchant setVariable ["RPG_merchantCategories", _uniqueCategories, true];
_merchant setVariable ["RPG_merchantName", _label, true];
if (_civilian isEqualType true) then {
    _merchant setVariable ["RPG_merchantCivilian", _civilian, true];
} else {
    // Agents have no group, so their side comes from the class config (3 = civilian).
    private _isCivilian = if (isNull group _merchant) then {
        getNumber (configOf _merchant >> "side") == 3
    } else {
        side _merchant isEqualTo civilian
    };
    _merchant setVariable ["RPG_merchantCivilian", _isCivilian, true];
};

[_merchant, "merchant:vehicles"] call RPG_fnc_removeDialogueTopic;
[_merchant, "merchant:gear"] call RPG_fnc_removeDialogueTopic;

private _vehicleCategories = _uniqueCategories select {
    private _category = _x;
    ((RPG_merchantCategoryDefinitions findIf {(_x select 0) isEqualTo _category}) >= 0 &&
    {(RPG_merchantCategoryDefinitions select (RPG_merchantCategoryDefinitions findIf {(_x select 0) isEqualTo _category}) select 2) isEqualTo "vehicle"})
};
private _gearCategories = _uniqueCategories select {
    private _category = _x;
    ((RPG_merchantCategoryDefinitions findIf {(_x select 0) isEqualTo _category}) >= 0 &&
    {(RPG_merchantCategoryDefinitions select (RPG_merchantCategoryDefinitions findIf {(_x select 0) isEqualTo _category}) select 2) isEqualTo "gear"})
};

if (_vehicleCategories isNotEqualTo []) then {
    [
        _merchant,
        "merchant:vehicles",
        "Buy vehicles",
        {
            params ["_npc", "_player", "_args"];
            _args params ["_merchant", "_categories"];
            [_player] call RPG_fnc_endDialogue;
            [_merchant, _categories] remoteExecCall ["RPG_fnc_openMerchantMenu", _player];
        },
        [_merchant, _vehicleCategories]
    ] call RPG_fnc_addDialogueTopic;
};
if (_gearCategories isNotEqualTo []) then {
    [
        _merchant,
        "merchant:gear",
        "Buy gear",
        {
            params ["_npc", "_player", "_args"];
            _args params ["_merchant", "_categories"];
            [_player] call RPG_fnc_endDialogue;
            [_merchant, _categories] remoteExecCall ["RPG_fnc_openMerchantMenu", _player];
        },
        [_merchant, _gearCategories]
    ] call RPG_fnc_addDialogueTopic;
};
[_merchant] call RPG_fnc_updateNpcMarker;

[true, count _uniqueCategories]
