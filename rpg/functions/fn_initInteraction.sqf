// Client: finds the nearest interactable, shows the HUD prompt, and handles the
// player-bound interaction key (RPG_interactAction).
if (!hasInterface) exitWith {};
if !(isNil "RPG_interactionStarted") exitWith {};

RPG_interactionStarted = true;
RPG_interactTarget = objNull;

[] spawn {
    waitUntil {!isNull (findDisplay 46)};
    (findDisplay 46) displayAddEventHandler ["KeyDown", {
        params ["", "_key"];
        if (
            !isNull RPG_interactTarget &&
            {!dialog} &&
            {_key in actionKeys RPG_interactAction}
        ) then {
            call RPG_fnc_useInteraction;
        };
        false
    }];

    while {true} do {
        private _target = objNull;
        if (
            !isNull player && {alive player} && {!dialog} &&
            {!(player getVariable ["RPG_isDowned", false])}
        ) then {
            private _candidates = (nearestObjects [player, [], RPG_interactDistance, true]) select {
                _x isNotEqualTo player &&
                {(_x getVariable ["RPG_interactions", []]) isNotEqualTo []} &&
                {alive _x || {!(_x isKindOf "CAManBase")}}
            };
            if (_candidates isNotEqualTo []) then {
                _target = _candidates select 0;
            };
        };
        RPG_interactTarget = _target;

        private _prompt = uiNamespace getVariable ["RPG_HUDDisplay", displayNull];
        private _control = _prompt displayCtrl 9110;
        if (!isNull _control) then {
            if (isNull _target) then {
                _control ctrlSetText "";
                _control ctrlSetBackgroundColor [0, 0, 0, 0];
            } else {
                private _options = _target getVariable ["RPG_interactions", []];
                private _keyName = actionKeysNames [RPG_interactAction, 1];
                private _text = "";
                if (_keyName isEqualTo "") then {
                    _text = format ["Bind '%1' (Options > Controls > Custom) to interact", RPG_interactActionName];
                } else {
                    _keyName = (_keyName splitString """") joinString "";
                    private _label = if (count _options == 1) then {
                        (_options select 0) select 1
                    } else {
                        format ["Interact (%1 options)", count _options]
                    };
                    _text = format ["[%1] %2", _keyName, _label];
                };
                _control ctrlSetText _text;
                _control ctrlSetBackgroundColor [0.035, 0.055, 0.05, 0.92];
            };
        };
        sleep 0.2;
    };
};
