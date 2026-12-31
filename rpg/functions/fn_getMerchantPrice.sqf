// Server/client: price of a merchant's item for one player, from its base price. Civilian merchants follow
// civilian reputation; the Negotiator skill lowers the price at every merchant.
// Server code passes the character ID of the buyer; without it the player at this machine is meant.
params [["_merchant", objNull], ["_basePrice", 0], ["_characterId", ""]];

if (isNull _merchant || {_basePrice <= 0}) exitWith {_basePrice};

private _multiplier = 1;
if (_merchant getVariable ["RPG_merchantCivilian", false]) then {
    private _reputations = if (isServer) then {RPG_factionReputation} else {RPG_clientFactionReputation};
    private _reputation = ((_reputations getOrDefault ["civilians", 0]) max -100) min 100;
    _multiplier = 1 - ((_reputation / 100) * RPG_civilianMerchantDiscountMax);
};
if ((["negotiator", _characterId] call RPG_fnc_getSkillRank) >= 1) then {
    _multiplier = _multiplier * (1 - RPG_negotiatorMerchantDiscount);
};
(round (_basePrice * _multiplier)) max 1
