// Server: true when all enemies of a spawn set are dead. Works for every set that has been spawned.
// For a world layer it stays true for good, also when it was cleared before the quest started.
//   waitUntil {sleep 2; [_questId, "main"] call RPG_fnc_isQuestSetCleared};
params [["_questId", ""], ["_spawnSetId", ""]];

private _stateKey = format ["%1:%2", _questId, _spawnSetId];
if ((RPG_questSpawnSetStates getOrDefault [_stateKey, ""]) isEqualTo "cleared") exitWith {true};

private _enemies = RPG_questSetEnemies getOrDefault [_stateKey, []];
_enemies isNotEqualTo [] && {(_enemies findIf {alive _x}) < 0}
