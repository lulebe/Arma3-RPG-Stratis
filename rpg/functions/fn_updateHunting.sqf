// Server, scheduled: one pass over all AI groups, wherever they came from. A group that sees a
// hostile player nearby, or is shot at by one, hunts that player until it loses track. Settings are
// in rpg\config\enemies.sqf. Called by the loop in RPG_fnc_initQuestSystem.
if (!isServer) exitWith {};

// Downed players and players in a dialogue are captive. Nobody can run after an aircraft.
private _players = allPlayers select {
    alive _x && {!captive _x} && {!((vehicle _x) isKindOf "Air")}
};

{
    private _group = _x;
    private _units = (units _group) select {alive _x};
    private _isHunting = _group getVariable ["RPG_isHunting", false];

    private _mayHunt = _units isNotEqualTo [] &&
        {local _group} &&
        {!(_group getVariable ["RPG_noHunt", false])} &&
        {(_units findIf {isPlayer _x || {_x getVariable ["RPG_noHunt", false]}}) < 0} &&
        {combatMode _group isNotEqualTo "BLUE"} && // never fire
        {behaviour (leader _group) isNotEqualTo "CARELESS"};
    if (!_mayHunt) then {
        if (_isHunting) then {[_group] call RPG_fnc_endHunt};
        continue;
    };

    private _hostilePlayers = _players select {((side _group) getFriend (side group _x)) < 0.6};
    if (_hostilePlayers isEqualTo [] && {!_isHunting}) then {continue};

    {
        if !(_x getVariable ["RPG_huntHandlersAdded", false]) then {
            _x setVariable ["RPG_huntHandlersAdded", true];
            _x addEventHandler ["Hit", {
                params ["_unit", "_source", "_damage", "_instigator"];
                [_unit, _source, _instigator] call RPG_fnc_reportAttack;
            }];
            _x addEventHandler ["Killed", {
                params ["_unit", "_killer", "_instigator"];
                [_unit, _killer, _instigator] call RPG_fnc_reportAttack;
            }];
            // A bullet passes very close.
            _x addEventHandler ["Suppressed", {
                params ["_unit", "_distance", "_shooter", "_instigator"];
                [_unit, _shooter, _instigator] call RPG_fnc_reportAttack;
            }];
        };
    } forEach _units;

    private _home = _group getVariable ["RPG_huntHome", []];
    if (!_isHunting && {_home isEqualTo [] || {time > (_group getVariable ["RPG_huntHomeUntil", 0])}}) then {
        _home = getPosATL (leader _group);
    };
    private _targets = _hostilePlayers select {(_x distance2D _home) <= RPG_huntMaxDistance};

    // For each soldier the nearest player they see themselves, or objNull. What the rest of the group
    // told them, or what they only heard, does not count.
    private _seenTargets = _units apply {
        private _unit = _x;
        private _nearest = objNull;
        {
            (_unit targetKnowledge (vehicle _x)) params ["", "", "_lastSeen", "", "_side"];
            if (
                (_isHunting || {(_unit distance _x) <= RPG_huntNoticeDistance}) &&
                {_lastSeen > 0} &&
                {time - _lastSeen <= 2 * RPG_worldTickSeconds} &&
                {_side isNotEqualTo sideUnknown} &&
                {isNull _nearest || {(_unit distance _x) < (_unit distance _nearest)}}
            ) then {
                _nearest = _x;
            };
        } forEach _targets;
        _nearest
    };

    private _attacker = _group getVariable ["RPG_huntAttacker", objNull];
    _group setVariable ["RPG_huntAttacker", objNull];
    private _target = (_seenTargets select {!isNull _x}) param [0, objNull];
    private _position = [];
    if (!isNull _target) then {
        _position = getPosATL _target;
    } else {
        // They know only roughly where the shot came from.
        if (_attacker in _targets) then {
            _target = _attacker;
            _position = _attacker getPos [random RPG_huntSearchRadius, random 360];
        };
    };

    if (!isNull _target) then {
        if (!_isHunting) then {
            [_group, _home] call RPG_fnc_startHunt;
            _isHunting = true;
        };
        _group setVariable ["RPG_huntTarget", _target];
        _group setVariable ["RPG_huntPosition", _position];
        _group setVariable ["RPG_huntSeenAt", time];
    };
    if (!_isHunting) then {continue};

    // A target who is dead, downed or in the air ends the hunt at once if they see nobody else.
    if (
        !((_group getVariable ["RPG_huntTarget", objNull]) in _hostilePlayers) ||
        {time - (_group getVariable ["RPG_huntSeenAt", 0]) > RPG_huntGiveUpSeconds}
    ) then {
        [_group] call RPG_fnc_endHunt;
        continue;
    };

    _position = _group getVariable ["RPG_huntPosition", _home];
    {
        private _unit = _x;
        // Crews and gunners stay in their seats, and soldiers who were told to stand still do so.
        if (
            !isNull objectParent _unit ||
            {!(_unit checkAIFeature "PATH")} ||
            {!(_unit checkAIFeature "MOVE")}
        ) then {continue};

        if ((_unit getVariable ["RPG_huntUnitBefore", []]) isEqualTo []) then {
            private _features = ["AUTOCOMBAT", "COVER", "SUPPRESSION", "FSM"] select {_unit checkAIFeature _x};
            _unit setVariable ["RPG_huntUnitBefore", [unitPos _unit, _features]];
            {_unit disableAI _x} forEach _features;
            _unit setUnitPos "UP";
        };

        private _seenTarget = _seenTargets select _forEachIndex;
        private _order = "search";
        if (!isNull _seenTarget) then {
            _order = ["advance", "stop"] select ((_unit distance _seenTarget) <= RPG_huntStopDistance);
        };

        // Keep a running order until it is done. The time limit frees soldiers who got stuck.
        (_unit getVariable ["RPG_huntOrder", ["", 0]]) params ["_lastOrder", "_expiresAt"];
        if (
            _order isEqualTo _lastOrder &&
            {_order isEqualTo "stop" || {time < _expiresAt && {!unitReady _unit}}}
        ) then {continue};
        _unit setVariable ["RPG_huntOrder", [_order, time + 10]];

        switch (_order) do {
            case "stop": {doStop _unit};
            case "advance": {
                private _distance = ((_unit distance _seenTarget) - RPG_huntStopDistance + 1) min RPG_huntBoundDistance;
                _unit doMove (_unit getPos [_distance, (_unit getDir _seenTarget) - 20 + random 40]);
            };
            case "search": {
                // The leader checks the exact place first, also inside a building.
                private _isExact = _unit isEqualTo leader _group && {(_unit distance _position) > 5};
                _unit doMove (if (_isExact) then {_position} else {
                    _position getPos [random RPG_huntSearchRadius, random 360]
                });
            };
        };
    } forEach _units;
} forEach allGroups;
