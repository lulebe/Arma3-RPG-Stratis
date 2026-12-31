// Server: gives a player what they find on a dead enemy. Every body can be searched once.
params [["_body", objNull], ["_player", objNull]];

if (!isServer || {isNull _player} || {!(_body getVariable ["RPG_isSearchable", false])}) exitWith {};
private _characterId = [_player] call RPG_fnc_getCharacterId;
if (_characterId isEqualTo "") exitWith {};
private _rank = ["scavenger", _characterId] call RPG_fnc_getSkillRank;
if (_rank < 1) exitWith {};
_body setVariable ["RPG_isSearchable", false, true];

// The merchants only know weapons without attachments, so look for the plain version of this one.
private _unlockedName = "";
private _weapon = _body getVariable ["RPG_searchWeapon", ""];
if (_rank >= 3 && {_weapon isNotEqualTo ""} && {random 1 < RPG_scavengerUnlockChance}) then {
    _weapon = toLower ([_weapon] call BIS_fnc_baseWeapon);
    private _catalogIndex = RPG_merchantCatalog findIf {toLower (_x select 0) isEqualTo _weapon};
    private _unlocks = RPG_merchantUnlocks getOrDefault [_characterId, []];
    if (_catalogIndex >= 0 && {!(((RPG_merchantCatalog select _catalogIndex) select 0) in _unlocks)}) then {
        private _className = (RPG_merchantCatalog select _catalogIndex) select 0;
        _unlocks pushBack _className;
        RPG_merchantUnlocks set [_characterId, _unlocks];
        _unlockedName = getText (configFile >> "CfgWeapons" >> _className >> "displayName");
    };
};

RPG_scavengerMoney params ["_minimum", "_maximum"];
private _money = _minimum + floor random (_maximum - _minimum + 1);
[_characterId, _money] call RPG_fnc_adjustMoney; // also saves and publishes the unlock

[_money, _rank >= 2, _unlockedName] remoteExecCall ["RPG_fnc_bodySearchResult", _player];
