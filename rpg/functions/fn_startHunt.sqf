// Server: switches a group to hunting. Arma's default for groups is to fire but stay in formation
// around a leader who does not move, so RPG_fnc_updateHunting orders each soldier itself.
params [["_group", grpNull], ["_home", [0, 0, 0]]];

_group setVariable ["RPG_isHunting", true];
_group setVariable ["RPG_huntHome", _home];
_group setVariable ["RPG_huntGroupBefore", [combatMode _group, speedMode _group, attackEnabled _group]];

_group setBehaviourStrong "AWARE"; // in "COMBAT" they crawl from cover to cover
_group setCombatMode "RED";
_group setSpeedMode "FULL";
_group enableAttack false; // the leader's own attack orders would replace the ones given here
_group allowFleeing 0;
