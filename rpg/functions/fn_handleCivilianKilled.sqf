// Server: lowers civilian reputation once when a player kills a civilian.
params [["_killed", objNull], ["_killer", objNull], ["_instigator", objNull]];

if (!isServer || {isNull _killed}) exitWith {};

// Arma reports every dead unit as civilian, so ask its group. Agents have no group, so their side
// comes from the class config (3 = civilian).
private _isCivilian =
    (_killed isKindOf "CAManBase") &&
    {
        (_killed getVariable ["RPG_ambientCivilian", false]) ||
        {_killed getVariable ["RPG_civilianPersistent", false]} ||
        {
            if (isNull group _killed) then {
                getNumber (configOf _killed >> "side") == 3
            } else {
                side group _killed isEqualTo civilian
            }
        }
    };
if (!_isCivilian) exitWith {};

private _player = objNull;
if (!isNull _instigator && {isPlayer _instigator}) then {
    _player = _instigator;
};
if (isNull _player && {!isNull _killer}) then {
    if (isPlayer _killer) then {
        _player = _killer;
    } else {
        private _crew = crew _killer;
        private _playerIndex = _crew findIf {isPlayer _x};
        if (_playerIndex >= 0) then {
            _player = _crew select _playerIndex;
        };
    };
};
if (isNull _player) exitWith {};

private _current = RPG_factionReputation getOrDefault ["civilians", 0];
if (!(_current isEqualType 0)) then {_current = 0};
private _penalty = missionNamespace getVariable ["RPG_civilianReputationPenalty", -5];
if (!(_penalty isEqualType 0)) then {_penalty = -5};
if ((["negotiator", [_player] call RPG_fnc_getCharacterId] call RPG_fnc_getSkillRank) >= 3) then {
    _penalty = _penalty * RPG_negotiatorPenaltyFactor;
};
["civilians", (_current + _penalty) max -100 min 100] call RPG_fnc_setFactionReputation;
