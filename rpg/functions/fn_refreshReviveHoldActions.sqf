// Client: gives every player the revive hold action of this machine: "Self-revive" on the own body and
// "Revive teammate" on the others. The loop in RPG_fnc_initMedicalUnit repeats this, so an action is only
// replaced for a new body or a new Medic rank. Replacing it more often would interrupt a running revive.
private _rank = ["medical"] call RPG_fnc_getSkillRank;
private _icon = "\a3\ui_f\data\IGUI\Cfg\holdactions\holdAction_revive_ca.paa";
{
    (_x getVariable ["RPG_reviveAction", [objNull, -1, -1]]) params ["_body", "_actionRank", "_actionId"];
    if (_body isNotEqualTo _x || {_actionRank isNotEqualTo _rank}) then {
        if (_body isEqualTo _x) then {
            [_x, _actionId] call BIS_fnc_holdActionRemove;
        };
        // Self-revive is only there when no other player is up.
        ([
            [
                "Revive teammate",
                "_this isNotEqualTo _target && {alive _target} && {_target getVariable ['RPG_isDowned', false]} && {!(_this getVariable ['RPG_isDowned', false])} && {_this distance _target <= RPG_reviveDistance}",
                "alive _caller && {alive _target} && {_target getVariable ['RPG_isDowned', false]} && {!(_caller getVariable ['RPG_isDowned', false])} && {_caller distance _target <= RPG_reviveDistance}"
            ],
            [
                "Self-revive",
                "_this isEqualTo _target && {_target getVariable ['RPG_isDowned', false]} && {(allPlayers findIf {alive _x && {!(_x getVariable ['RPG_isDowned', false])}}) < 0}",
                "alive _target && {_target getVariable ['RPG_isDowned', false]}"
            ]
        ] select (_x isEqualTo player)) params ["_title", "_showCondition", "_holdCondition"];
        _actionId = [
            _x,
            format ["<t color='#C5D79B'>%1</t>", _title],
            _icon,
            _icon,
            _showCondition,
            _holdCondition,
            {},
            {},
            {
                params ["_target", "_caller"];
                if (isServer) then {
                    [_caller, _target] call RPG_fnc_requestRevive;
                } else {
                    [_caller, _target] remoteExecCall ["RPG_fnc_requestRevive", 2];
                };
            },
            {},
            [],
            RPG_reviveSeconds select _rank,
            1000,
            false,
            true
        ] call BIS_fnc_holdActionAdd;
        _x setVariable ["RPG_reviveAction", [_x, _rank, _actionId]];
    };
} forEach allPlayers;
