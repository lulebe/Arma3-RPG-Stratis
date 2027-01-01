// Server: shows every player the banner for a quest that starts or ends.
//   _state      : "active", "completed", "failed" or "canceled".
//   _xp, _money : optional rewards to show; the money is the quest's base amount.
// Call it after the change is published, because the banner replaces those about the quest's objectives.
params [["_questId", ""], ["_state", ""], ["_name", ""], ["_xp", 0], ["_money", 0]];

{
    private _rewards = [];
    if (_xp > 0) then {_rewards pushBack format ["+%1 XP", _xp]};
    if (_money > 0) then {
        private _playerMoney = [_questId, _money, [_x] call RPG_fnc_getCharacterId] call RPG_fnc_getQuestMoney;
        _rewards pushBack format ["+%1 CR", _playerMoney toFixed 0];
    };
    private _banner = [_questId, _state, _name, _rewards joinString "   "];
    if (local _x) then {
        _banner call RPG_fnc_showQuestBanner;
    } else {
        _banner remoteExecCall ["RPG_fnc_showQuestBanner", _x];
    };
} forEach allPlayers;
