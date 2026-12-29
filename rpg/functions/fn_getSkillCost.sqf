// Returns [skillPoints, money] for learning a skill rank, from RPG_skillCosts
// (rpg\config\teachers.sqf) or RPG_skillCostDefault.
params [["_skillId", ""], ["_rank", 1]];

private _override = RPG_skillCosts findIf {
    (_x select 0) isEqualTo _skillId && {(_x select 1) isEqualTo _rank}
};
if (_override >= 0) exitWith {
    private _entry = RPG_skillCosts select _override;
    [_entry select 2, _entry select 3]
};
+RPG_skillCostDefault
