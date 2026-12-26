// Server/client: applies civilian-goodwill pricing to a merchant base price.
params [["_merchant", objNull], ["_basePrice", 0]];

if (isNull _merchant || {_basePrice <= 0}) exitWith {_basePrice};
if (!(_merchant getVariable ["RPG_merchantCivilian", false])) exitWith {_basePrice};

private _reputation = 0;
if (isServer) then {
    _reputation = if (!isNil "RPG_factionReputation") then {
        RPG_factionReputation getOrDefault ["civilians", 0]
    } else {
        0
    };
} else {
    _reputation = if (!isNil "RPG_clientFactionReputation") then {
        RPG_clientFactionReputation getOrDefault ["civilians", 0]
    } else {
        0
    };
};
if (!(_reputation isEqualType 0)) then {_reputation = 0};
_reputation = (_reputation max -100) min 100;

private _maxDiscount = if (!isNil "RPG_civilianMerchantDiscountMax") then {
    RPG_civilianMerchantDiscountMax
} else {
    0.25
};
if (!(_maxDiscount isEqualType 0)) then {_maxDiscount = 0.25};

private _multiplier = 1 - ((_reputation / 100) * _maxDiscount);
private _price = round (_basePrice * _multiplier);
(_price max 1)
