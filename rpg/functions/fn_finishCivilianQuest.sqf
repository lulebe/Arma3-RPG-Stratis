// Server: completes a runtime civilian quest and restores the giver to ambient behavior.
//   _money      : optional money for each player instead of the kind's normal reward; -1 for that reward.
//   _reputation : optional civilian goodwill; 0 for an ending that helps nobody.
params [["_giver", objNull], ["_questId", ""], ["_player", objNull], ["_money", -1], ["_reputation", RPG_civilianQuestReputation]];

if (!isServer || {isNull _giver} || {_questId isEqualTo ""}) exitWith {[false, "Invalid civilian quest completion."]};
if ((RPG_questStates getOrDefault [_questId, "available"]) isNotEqualTo "active") exitWith {
    [false, format ["Civilian quest '%1' is not active.", _questId]]
};

[_giver, _questId] call RPG_fnc_releaseCivilianQuest;

private _baseReputation = RPG_factionReputation getOrDefault ["civilians", 0];
if (!(_baseReputation isEqualType 0)) then {_baseReputation = 0};
["civilians", (_baseReputation + _reputation) max -100 min 100] call RPG_fnc_setFactionReputation;
if (_money >= 0) then {
    (RPG_questDefinitions select (RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId})) set [6, _money];
};

private _result = [_questId] call RPG_fnc_completeQuest;
[] call RPG_fnc_markCampaignDirty;
_result
