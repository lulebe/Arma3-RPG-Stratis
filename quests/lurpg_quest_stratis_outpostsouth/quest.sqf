// Placeholder until you export 'RPG_quest_lurpg_quest_stratis_outpostsouth.Stratis' from Eden over this file.
// Four soldiers on the ground at a guessed spot.
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer2 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};
private _layer0 = (_allWhitelisted || {"bootstrap" in _layerWhiteList}) && {!("bootstrap" in _layerBlackList)};

private _groups = [];
private _groupIDs = [];
private _objects = [];
private _objectIDs = [];
private _triggers = [];
private _triggerIDs = [];

private _group = grpNull;
if (_layer2) then {
	_group = createGroup east;
	_groups pushback _group;
	_groupIDs pushback 3;
};

private _item4 = objNull;
if (_layer2) then {
	_item4 = _group createUnit ["O_Soldier_TL_F",[2500,2200,0],[],0,"NONE"];
	_this = _item4;
	_group selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 4;
};

private _item5 = objNull;
if (_layer2) then {
	_item5 = _group createUnit ["O_Soldier_AR_F",[2505,2195,0],[],0,"NONE"];
	_this = _item5;
	_objects pushback _this;
	_objectIDs pushback 5;
};

private _item6 = objNull;
if (_layer2) then {
	_item6 = _group createUnit ["O_Soldier_F",[2495,2195,0],[],0,"NONE"];
	_this = _item6;
	_objects pushback _this;
	_objectIDs pushback 6;
};

private _item7 = objNull;
if (_layer2) then {
	_item7 = _group createUnit ["O_Soldier_F",[2510,2190,0],[],0,"NONE"];
	_this = _item7;
	_objects pushback _this;
	_objectIDs pushback 7;
};

private _item1 = objNull;
if (_layer0) then {
	_item1 = createTrigger ["EmptyDetector",[2500,2200,0],true];
	_this = _item1;
	_triggers pushback _this;
	_triggerIDs pushback 1;
	_item1 setPosATL [2500,2200,0];
	_this setTriggerArea [150,150,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_outpostsouth_main = _this;
};

[[_objects,_groups,_triggers,[],[],[]],[_objectIDs,_groupIDs,_triggerIDs,[],[],[]]]
