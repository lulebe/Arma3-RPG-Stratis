// Client: calls a supply drop to the spot the player looks at. Runs when RPG_supplyDropKey is pressed.
// From rank 3 on, a menu asks whether to drop the crate or an unlocked vehicle.
private _target = ["supplyDrop", RPG_supplyDropRange] call RPG_fnc_prepareSkillCall;
if (_target isEqualTo []) exitWith {};
if ((["supplyDrop"] call RPG_fnc_getSkillRank) < 3) exitWith {["crate", _target] call RPG_fnc_orderSupplyDrop};

private _options = [
    ["crate", format ["Supply crate: %1 CR", RPG_supplyDropCratePrice], RPG_skillIcons get "supplyDrop"]
];
{
    _x params ["_className", "_categoryId", "", "_kind"];
    private _config = configFile >> "CfgVehicles" >> _className;
    private _categoryIndex = RPG_merchantCategoryDefinitions findIf {(_x select 0) isEqualTo _categoryId};
    if (
        _categoryIndex >= 0 &&
        // Backpacks are of the kind "vehicle" too, but are in a gear category.
        {((RPG_merchantCategoryDefinitions select _categoryIndex) select 2) isEqualTo "vehicle"} &&
        {RPG_clientMerchantUnlocks getOrDefault [_className, false]} &&
        {isClass _config} &&
        // Planes could not take off from where they land.
        {!(_className isKindOf "Plane")}
    ) then {
        _options pushBack [
            _className,
            format ["%1: %2 CR", getText (_config >> "displayName"), RPG_supplyDropVehiclePrice],
            (RPG_merchantCategoryDefinitions select _categoryIndex) select 3
        ];
    };
} forEach RPG_merchantCatalog;

["Supply Drop", _options, RPG_fnc_orderSupplyDrop, _target] call RPG_fnc_openOptionMenu;
