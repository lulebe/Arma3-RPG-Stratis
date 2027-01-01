// Export of 'RPG_quest_lurpg_quest_stratis_baldhill.Stratis'
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer0 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};
private _markers = [];
private _markerIDs = [];
private _groups = [];
private _groupIDs = [];
private _item1 = grpNull;
if (_layer0) then {
	_item1 = createGroup east;
	_this = _item1;
	_groups pushback _this;
	_groupIDs pushback 1;
};

private _item2 = grpNull;
if (_layer0) then {
	_item2 = createGroup east;
	_this = _item2;
	_groups pushback _this;
	_groupIDs pushback 2;
};

private _item3 = grpNull;
if (_layer0) then {
	_item3 = createGroup east;
	_this = _item3;
	_groups pushback _this;
	_groupIDs pushback 3;
};

private _item4 = grpNull;
if (_layer0) then {
	_item4 = createGroup east;
	_this = _item4;
	_groups pushback _this;
	_groupIDs pushback 4;
};

private _item5 = grpNull;
if (_layer0) then {
	_item5 = createGroup east;
	_this = _item5;
	_groups pushback _this;
	_groupIDs pushback 5;
};

private _item6 = grpNull;
if (_layer0) then {
	_item6 = createGroup east;
	_this = _item6;
	_groups pushback _this;
	_groupIDs pushback 6;
};

private _objects = [];
private _objectIDs = [];
private _units = [];
private _agents = [];
private _item7 = objNull;
if (_layer0) then {
	_item7 = createVehicle ["Land_BagFence_Long_F",[4602.6,5300.11,0.0],[],0,"CAN_COLLIDE"];
	_this = _item7;
	_objects pushback _this;
	_objectIDs pushback 7;
	_this setDir 300;
	_this setPosATL [4602.6,5300.11,0.0];
};

private _item8 = objNull;
if (_layer0) then {
	_item8 = createVehicle ["Land_BagFence_Long_F",[4604.2,5302.89,0.0],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setDir 300;
	_this setPosATL [4604.2,5302.89,0.0];
};

private _item9 = objNull;
if (_layer0) then {
	_item9 = createVehicle ["Land_BagFence_Long_F",[4653.4,5281.89,0.0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setDir 120;
	_this setPosATL [4653.4,5281.89,0.0];
};

private _item10 = objNull;
if (_layer0) then {
	_item10 = createVehicle ["Land_BagFence_Long_F",[4651.8,5279.11,0.0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setDir 120;
	_this setPosATL [4651.8,5279.11,0.0];
};

private _item11 = objNull;
if (_layer0) then {
	_item11 = createVehicle ["Land_BagFence_Long_F",[4589.01,5266.75,0.0],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setDir 225;
	_this setPosATL [4589.01,5266.75,0.0];
};

private _item12 = objNull;
if (_layer0) then {
	_item12 = createVehicle ["Land_BagFence_Long_F",[4586.75,5269.01,0.0],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setDir 225;
	_this setPosATL [4586.75,5269.01,0.0];
};

private _item13 = objNull;
if (_layer0) then {
	_item13 = createVehicle ["Land_TentA_F",[4630.0,5290.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setDir 20;
	_this setPosATL [4630.0,5290.0,0.0];
};

private _item14 = objNull;
if (_layer0) then {
	_item14 = createVehicle ["Land_TentA_F",[4634.0,5286.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setDir 20;
	_this setPosATL [4634.0,5286.0,0.0];
};

private _item15 = objNull;
if (_layer0) then {
	_item15 = createVehicle ["Land_Campfire_F",[4626.0,5282.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setDir 0;
	_this setPosATL [4626.0,5282.0,0.0];
};

private _item16 = objNull;
if (_layer0) then {
	_item16 = createVehicle ["Land_PortableLongRangeRadio_F",[4628.0,5285.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setDir 0;
	_this setPosATL [4628.0,5285.0,0.0];
};

private _item17 = objNull;
if (_layer0) then {
	_item17 = createVehicle ["Land_BagFence_Long_F",[4572.0,5293.4,0.0],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setDir 270;
	_this setPosATL [4572.0,5293.4,0.0];
};

private _item18 = objNull;
if (_layer0) then {
	_item18 = createVehicle ["Land_BagFence_Long_F",[4572.0,5296.6,0.0],[],0,"CAN_COLLIDE"];
	_this = _item18;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setDir 270;
	_this setPosATL [4572.0,5296.6,0.0];
};

private _item19 = objNull;
if (_layer0) then {
	_item19 = createVehicle ["O_static_AA_F",[4603.17,5297.17,0],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setDir 300;
	_this setPosATL [4603.17,5297.17,0.2];
	lurpg_quest_stratis_baldhill_aa1 = _this;
	_this setVehicleVarName "lurpg_quest_stratis_baldhill_aa1";
};

private _item20 = objNull;
if (_layer0) then {
	_item20 = _item1 createUnit ["O_Soldier_F",[4606.17,5297.17,0.0],[],0,"CAN_COLLIDE"];
	_this = _item20;
	_item1 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 20;
	_this setPosATL [4606.17,5297.17,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item21 = objNull;
if (_layer0) then {
	_item21 = createVehicle ["O_static_AA_F",[4650.0,5282.0,0],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setDir 120;
	_this setPosATL [4650.0,5282.0,0.2];
	lurpg_quest_stratis_baldhill_aa2 = _this;
	_this setVehicleVarName "lurpg_quest_stratis_baldhill_aa2";
};

private _item22 = objNull;
if (_layer0) then {
	_item22 = _item2 createUnit ["O_Soldier_F",[4653.0,5282.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosATL [4653.0,5282.0,0.0];
	_this setDir 120;
	_this setFormDir 120;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item23 = objNull;
if (_layer0) then {
	_item23 = createVehicle ["O_HMG_01_high_F",[4590.0,5270.0,0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setDir 225;
	_this setPosATL [4590.0,5270.0,0.2];
};

private _item24 = objNull;
if (_layer0) then {
	_item24 = _item3 createUnit ["O_Soldier_F",[4593.0,5270.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_item3 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosATL [4593.0,5270.0,0.0];
	_this setDir 225;
	_this setFormDir 225;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item25 = objNull;
if (_layer0) then {
	_item25 = _item4 createUnit ["O_Soldier_SL_F",[4626.0,5288.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_item4 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosATL [4626.0,5288.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item26 = objNull;
if (_layer0) then {
	_item26 = _item4 createUnit ["O_Soldier_F",[4634.0,5280.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosATL [4634.0,5280.0,0.0];
	_this setDir 108;
	_this setFormDir 108;
	_this setSkill 0.4;
};

private _item27 = objNull;
if (_layer0) then {
	_item27 = _item4 createUnit ["O_medic_F",[4621.0,5278.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item27;
	_objects pushback _this;
	_objectIDs pushback 27;
	_this setPosATL [4621.0,5278.0,0.0];
	_this setDir 231;
	_this setFormDir 231;
	_this setSkill 0.4;
};

private _item28 = objNull;
if (_layer0) then {
	_item28 = _item5 createUnit ["O_Soldier_TL_F",[4590.0,5320.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item28;
	_item5 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 28;
	_this setPosATL [4590.0,5320.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item29 = objNull;
if (_layer0) then {
	_item29 = _item5 createUnit ["O_Soldier_AR_F",[4593.0,5320.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item29;
	_objects pushback _this;
	_objectIDs pushback 29;
	_this setPosATL [4593.0,5320.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item30 = objNull;
if (_layer0) then {
	_item30 = _item5 createUnit ["O_Soldier_GL_F",[4596.0,5320.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item30;
	_objects pushback _this;
	_objectIDs pushback 30;
	_this setPosATL [4596.0,5320.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item31 = objNull;
if (_layer0) then {
	_item31 = _item5 createUnit ["O_Soldier_F",[4589.48,5314.05,0.0],[],0,"CAN_COLLIDE"];
	_this = _item31;
	_objects pushback _this;
	_objectIDs pushback 31;
	_this setPosATL [4589.48,5314.05,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item32 = objNull;
if (_layer0) then {
	_item32 = _item6 createUnit ["O_soldier_M_F",[4575.0,5295.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item32;
	_item6 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 32;
	_this setPosATL [4575.0,5295.0,0.0];
	_this setDir 270;
	_this setFormDir 270;
	_this setSkill 0.4;
};

private _triggers = [];
private _triggerIDs = [];
private _item33 = objNull;
if (_layer0) then {
	_item33 = createTrigger ["EmptyDetector",[4620,5290,0],true];
	_this = _item33;
	_triggers pushback _this;
	_triggerIDs pushback 33;
	_this setTriggerArea [420,420,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_baldhill_main = _this;
	_this setVehicleVarName "RPG_quest_lurpg_quest_stratis_baldhill_main";
};

// Group attributes
if (!isNull _item1) then {
	_item1 setBehaviour "AWARE";
	_item1 setSpeedMode "LIMITED";
	_item1 enableDynamicSimulation true;
};
if (!isNull _item2) then {
	_item2 setBehaviour "AWARE";
	_item2 setSpeedMode "LIMITED";
	_item2 enableDynamicSimulation true;
};
if (!isNull _item3) then {
	_item3 setBehaviour "AWARE";
	_item3 setSpeedMode "LIMITED";
	_item3 enableDynamicSimulation true;
};
if (!isNull _item4) then {
	_item4 setBehaviour "SAFE";
	_item4 setSpeedMode "LIMITED";
	_item4 enableDynamicSimulation true;
};
if (!isNull _item5) then {
	_item5 setBehaviour "SAFE";
	_item5 setSpeedMode "LIMITED";
	_item5 enableDynamicSimulation true;
};
if (!isNull _item6) then {
	_item6 setBehaviour "AWARE";
	_item6 setSpeedMode "LIMITED";
	_item6 enableDynamicSimulation true;
};
// Crews
if (!isNull _item20 && {!isNull _item19}) then {_item20 moveInTurret [_item19,[0]]};
if (!isNull _item22 && {!isNull _item21}) then {_item22 moveInTurret [_item21,[0]]};
if (!isNull _item24 && {!isNull _item23}) then {_item24 moveInTurret [_item23,[0]]};
private _waypoints = [];
private _waypointIDs = [];
private _item34 = [];
if (_layer0) then {
	_item34 = _item5 addWaypoint [[4660.0,5320.0,0],0];
	_this = _item34;
	_waypoints pushback _this;
	_waypointIDs pushback 34;
	_this setWaypointType "MOVE";
};

private _item35 = [];
if (_layer0) then {
	_item35 = _item5 addWaypoint [[4670.0,5250.0,0],0];
	_this = _item35;
	_waypoints pushback _this;
	_waypointIDs pushback 35;
	_this setWaypointType "MOVE";
};

private _item36 = [];
if (_layer0) then {
	_item36 = _item5 addWaypoint [[4578.27,5249.0,0],0];
	_this = _item36;
	_waypoints pushback _this;
	_waypointIDs pushback 36;
	_this setWaypointType "MOVE";
};

private _item37 = [];
if (_layer0) then {
	_item37 = _item5 addWaypoint [[4591.73,5321.0,0],0];
	_this = _item37;
	_waypoints pushback _this;
	_waypointIDs pushback 37;
	_this setWaypointType "CYCLE";
};

private _logics = [];
private _logicIDs = [];
isNil {
	if !(isNull _item19) then {
		this = _item19;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull _item21) then {
		this = _item21;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull _item23) then {
		this = _item23;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull (leader _item6)) then {
		this = (leader _item6);
		this setVariable ["RPG_noHunt", true];
	};
};
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
