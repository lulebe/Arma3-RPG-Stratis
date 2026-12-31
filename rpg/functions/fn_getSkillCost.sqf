// Server/client: returns [skillPoints, money] for learning a skill rank, from RPG_skillCosts
// (rpg\config\teachers.sqf) or RPG_skillCostDefault. The money follows civilian reputation.
params [["_skillId", ""], ["_rank", 1]];

private _rankCosts = RPG_skillCosts getOrDefault [_skillId, []];
(_rankCosts param [_rank - 1, RPG_skillCostDefault]) params ["_points", "_money"];
private _reputations = if (isServer) then {RPG_factionReputation} else {RPG_clientFactionReputation};
private _reputation = ((_reputations getOrDefault ["civilians", 0]) max -100) min 100;
[_points, round (_money * (1 - ((_reputation / 100) * RPG_civilianDiscountMax)))]
