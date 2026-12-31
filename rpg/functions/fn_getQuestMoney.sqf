// Server/client: money one player gets for completing a quest. Rank 2 of the Negotiator skill raises the
// pay for civilian errands. Server code passes the character ID; without it the player at this machine is meant.
params [["_questId", ""], ["_baseMoney", 0], ["_characterId", ""]];

if ((_questId find "civilian_") isNotEqualTo 0) exitWith {_baseMoney};
private _bonus = [0, RPG_negotiatorErrandBonus] select ((["negotiator", _characterId] call RPG_fnc_getSkillRank) >= 2);
round (_baseMoney * (1 + _bonus))
