// Server/client: price of one magazine, grenade or explosive.
params [["_magazine", ""]];

private _config = configFile >> "CfgMagazines" >> _magazine;
private _fixedPrice = RPG_ammoPrices getOrDefault [configName _config, -1];
if (_fixedPrice >= 0) exitWith {_fixedPrice};

private _ammoConfig = configFile >> "CfgAmmo" >> getText (_config >> "ammo");
private _simulation = toLower getText (_ammoConfig >> "simulation");
if (_simulation in ["shotrocket", "shotmissile"]) exitWith {RPG_ammoPriceRocket};
if (_simulation isNotEqualTo "shotbullet") exitWith {RPG_ammoPriceOther};

// Bullets: stronger rounds and bigger magazines cost more, in steps of 5.
private _price = getNumber (_config >> "count") * (getNumber (_ammoConfig >> "hit") ^ 2) * RPG_ammoPriceBulletFactor;
(5 * round (_price / 5)) max 5
