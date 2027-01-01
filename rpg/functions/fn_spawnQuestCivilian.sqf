// Server: creates a standing civilian with a name for a runtime civilian quest. Nobody can hurt them, and
// RPG_fnc_releaseCivilianQuest turns them into an ambient civilian when the quest ends.
//   _uniform, _headgear : optional item classes, for quests that describe the clothes.
params ["_questId", "_position", "_direction", "_name", ["_uniform", ""], ["_headgear", ""]];

private _person = [_position, _direction] call RPG_fnc_spawnCivilian;
_person setVariable ["RPG_dialogueName", _name, true];
_person allowDamage false;
_person setCaptive true;
if (_uniform isNotEqualTo "") then {
    _person forceAddUniform _uniform;
    _person addHeadgear _headgear;
};
((RPG_runtimeQuestAssets get format ["%1:runtime", _questId]) select 0) pushBack _person;
_person
