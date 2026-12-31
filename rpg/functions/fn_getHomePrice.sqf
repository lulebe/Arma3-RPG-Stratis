// Server/client: price of a home for one player. Rank 3 of the Negotiator skill lowers it.
// Server code passes the character ID of the buyer; without it the player at this machine is meant.
params [["_basePrice", 0], ["_characterId", ""]];

private _discount = [0, RPG_negotiatorHomeDiscount] select ((["negotiator", _characterId] call RPG_fnc_getSkillRank) >= 3);
round (_basePrice * (1 - _discount))
