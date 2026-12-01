if (!hasInterface) exitWith {};
if !(isNil "RPG_HUDLoopStarted") exitWith {};

RPG_HUDLoopStarted = true;
[] spawn {
    "RPG_HUD" cutRsc ["RPG_HUD", "PLAIN", 0, true];
    waitUntil {!isNull (uiNamespace getVariable ["RPG_HUDDisplay", displayNull])};

    while {true} do {
        if (isNull (uiNamespace getVariable ["RPG_HUDDisplay", displayNull])) then {
            "RPG_HUD" cutRsc ["RPG_HUD", "PLAIN", 0, true];
            waitUntil {!isNull (uiNamespace getVariable ["RPG_HUDDisplay", displayNull])};
        };
        call RPG_fnc_refreshHud;
        sleep 0.5;
    };
};
