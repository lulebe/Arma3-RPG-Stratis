// Server: records a player cancelling an offered quest.
// This is campaign state, not a failure. It runs before quest start, so no Eden
// assets were spawned and no cleanup is required.
//   [_questId, _player] call RPG_fnc_cancelQuestOffer
params [
    ["_questId", "", [""]],
    ["_player", objNull, [objNull]]
];

if (!isServer) exitWith {[false, "Canceled quest offers must be recorded by the server."]};
if (_questId isEqualTo "") exitWith {[false, "A quest ID is required."]};

private _state = RPG_questStates getOrDefault [_questId, "available"];
if (_state isNotEqualTo "available") exitWith {
    [false, format ["Quest '%1' cannot be canceled from state '%2'.", _questId, _state]]
};

RPG_questStates set [_questId, "canceled"];
RPG_questParticipants set [_questId, []];

private _characterId = "";
if (!isNull _player) then {_characterId = [_player] call RPG_fnc_getCharacterId};
diag_log format [
    "[RPG] Quest offer '%1' was canceled by player '%2'.",
    _questId,
    _characterId
];
[] call RPG_fnc_markCampaignDirty;
[] call RPG_fnc_refreshQuestOfferMarkers;
[true, "canceled"]
