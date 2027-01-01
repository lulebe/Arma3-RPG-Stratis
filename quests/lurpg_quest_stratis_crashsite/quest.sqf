// Export of 'RPG_quest_lurpg_quest_stratis_crashsite.Stratis'
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer0 = (_allWhitelisted || {"pilot" in _layerWhiteList}) && {!("pilot" in _layerBlackList)};
private _layer1 = (_allWhitelisted || {"bootstrap" in _layerWhiteList}) && {!("bootstrap" in _layerBlackList)};
private _layer2 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};
private _markers = [];
private _markerIDs = [];
private _groups = [];
private _groupIDs = [];
private _item1 = grpNull;
if (_layer2) then {
	_item1 = createGroup east;
	_this = _item1;
	_groups pushback _this;
	_groupIDs pushback 1;
};

private _item2 = grpNull;
if (_layer2) then {
	_item2 = createGroup east;
	_this = _item2;
	_groups pushback _this;
	_groupIDs pushback 2;
};

private _item3 = grpNull;
if (_layer2) then {
	_item3 = createGroup east;
	_this = _item3;
	_groups pushback _this;
	_groupIDs pushback 3;
};

private _item4 = grpNull;
if (_layer2) then {
	_item4 = createGroup east;
	_this = _item4;
	_groups pushback _this;
	_groupIDs pushback 4;
};

private _item5 = grpNull;
if (_layer2) then {
	_item5 = createGroup east;
	_this = _item5;
	_groups pushback _this;
	_groupIDs pushback 5;
};

private _objects = [];
private _objectIDs = [];
private _units = [];
private _agents = [];
private _item6 = objNull;
if (_layer0) then {
	_item6 = createAgent ["B_Helipilot_F",[3611.38,6770.97,0.48],[],0,"CAN_COLLIDE"];
	_this = _item6;
	_agents pushBack _this;
	_objects pushback _this;
	_objectIDs pushback 6;
	_this setPosATL [3611.38,6770.97,0.48];
	_this setDir 160;
	lurpg_quest_stratis_crashsite_pilot = _this;
	_this setVehicleVarName "lurpg_quest_stratis_crashsite_pilot";
	_this allowDamage false;
	_this disableAI "MOVE";
	_this setName "Lieutenant Hale";
};

private _item7 = objNull;
if (_layer2) then {
	_item7 = createVehicle ["Land_Wreck_Heli_Attack_01_F",[3762.52,6904.01,0.0],[],0,"CAN_COLLIDE"];
	_this = _item7;
	_objects pushback _this;
	_objectIDs pushback 7;
	_this setDir 140;
	_this setPosATL [3762.52,6904.01,0.0];
};

private _item8 = objNull;
if (_layer2) then {
	_item8 = createVehicle ["Land_PlasticCase_01_medium_F",[3769.52,6900.01,0.0],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setDir 30;
	_this setPosATL [3769.52,6900.01,0.0];
	lurpg_quest_stratis_crashsite_recorder = _this;
	_this setVehicleVarName "lurpg_quest_stratis_crashsite_recorder";
	_this allowDamage false;
};

private _item9 = objNull;
if (_layer2) then {
	_item9 = createVehicle ["Land_BagFence_Long_F",[3801.8,6932.89,0.0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setDir 60;
	_this setPosATL [3801.8,6932.89,0.0];
};

private _item10 = objNull;
if (_layer2) then {
	_item10 = createVehicle ["Land_BagFence_Long_F",[3803.4,6930.11,0.0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setDir 60;
	_this setPosATL [3803.4,6930.11,0.0];
};

private _item11 = objNull;
if (_layer2) then {
	_item11 = createVehicle ["Land_BagFence_Long_F",[3717.35,6937.14,0.0],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setDir 320;
	_this setPosATL [3717.35,6937.14,0.0];
};

private _item12 = objNull;
if (_layer2) then {
	_item12 = createVehicle ["Land_BagFence_Long_F",[3719.8,6939.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setDir 320;
	_this setPosATL [3719.8,6939.2,0.0];
};

private _item13 = objNull;
if (_layer2) then {
	_item13 = createVehicle ["Land_Campfire_F",[3745.0,6905.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setDir 0;
	_this setPosATL [3745.0,6905.0,0.0];
};

private _item14 = objNull;
if (_layer2) then {
	_item14 = createVehicle ["Land_TentA_F",[3741.0,6901.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setDir 60;
	_this setPosATL [3741.0,6901.0,0.0];
};

private _item15 = objNull;
if (_layer2) then {
	_item15 = _item1 createUnit ["O_Soldier_SL_F",[3771.52,6906.01,0.0],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_item1 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setPosATL [3771.52,6906.01,0.0];
	_this setDir 77;
	_this setFormDir 77;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item16 = objNull;
if (_layer2) then {
	_item16 = _item1 createUnit ["O_Soldier_F",[3754.52,6899.01,0.0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setPosATL [3754.52,6899.01,0.0];
	_this setDir 238;
	_this setFormDir 238;
	_this setSkill 0.4;
};

private _item17 = objNull;
if (_layer2) then {
	_item17 = _item1 createUnit ["O_medic_F",[3765.02,6893.88,0.0],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setPosATL [3765.02,6893.88,0.0];
	_this setDir 170;
	_this setFormDir 170;
	_this setSkill 0.4;
};

private _item18 = objNull;
if (_layer2) then {
	_item18 = _item2 createUnit ["O_Soldier_TL_F",[3730.0,6950.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item18;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setPosATL [3730.0,6950.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item19 = objNull;
if (_layer2) then {
	_item19 = _item2 createUnit ["O_Soldier_AR_F",[3733.0,6950.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setPosATL [3733.0,6950.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item20 = objNull;
if (_layer2) then {
	_item20 = _item2 createUnit ["O_Soldier_GL_F",[3736.0,6950.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item20;
	_objects pushback _this;
	_objectIDs pushback 20;
	_this setPosATL [3736.0,6950.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item21 = objNull;
if (_layer2) then {
	_item21 = _item2 createUnit ["O_Soldier_F",[3730.0,6947.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosATL [3730.0,6947.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item22 = objNull;
if (_layer2) then {
	_item22 = _item3 createUnit ["O_Soldier_TL_F",[3700.0,6860.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_item3 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosATL [3700.0,6860.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item23 = objNull;
if (_layer2) then {
	_item23 = _item3 createUnit ["O_Soldier_AR_F",[3703.0,6860.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosATL [3703.0,6860.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item24 = objNull;
if (_layer2) then {
	_item24 = _item3 createUnit ["O_Soldier_F",[3706.0,6860.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosATL [3706.0,6860.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item25 = objNull;
if (_layer2) then {
	_item25 = _item4 createUnit ["O_soldier_M_F",[3800.0,6930.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_item4 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosATL [3800.0,6930.0,0.0];
	_this setDir 60;
	_this setFormDir 60;
	_this setSkill 0.4;
};

private _item26 = objNull;
if (_layer2) then {
	_item26 = _item5 createUnit ["O_soldier_M_F",[3720.5,6935.87,0.0],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_item5 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosATL [3720.5,6935.87,0.0];
	_this setDir 320;
	_this setFormDir 320;
	_this setSkill 0.4;
};

private _triggers = [];
private _triggerIDs = [];
private _item27 = objNull;
if (_layer1) then {
	_item27 = createTrigger ["EmptyDetector",[3760,6915,0],true];
	_this = _item27;
	_triggers pushback _this;
	_triggerIDs pushback 27;
	_this setTriggerArea [380,380,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_crashsite_main = _this;
	_this setVehicleVarName "RPG_quest_lurpg_quest_stratis_crashsite_main";
};

// Group attributes
if (!isNull _item1) then {
	_item1 setBehaviour "SAFE";
	_item1 setSpeedMode "LIMITED";
	_item1 enableDynamicSimulation true;
};
if (!isNull _item2) then {
	_item2 setBehaviour "SAFE";
	_item2 setSpeedMode "LIMITED";
	_item2 enableDynamicSimulation true;
};
if (!isNull _item3) then {
	_item3 setBehaviour "SAFE";
	_item3 setSpeedMode "LIMITED";
	_item3 enableDynamicSimulation true;
};
if (!isNull _item4) then {
	_item4 setBehaviour "AWARE";
	_item4 setSpeedMode "LIMITED";
	_item4 enableDynamicSimulation true;
};
if (!isNull _item5) then {
	_item5 setBehaviour "AWARE";
	_item5 setSpeedMode "LIMITED";
	_item5 enableDynamicSimulation true;
};
// Crews
private _waypoints = [];
private _waypointIDs = [];
private _item28 = [];
if (_layer2) then {
	_item28 = _item2 addWaypoint [[3800.0,6945.0,0],0];
	_this = _item28;
	_waypoints pushback _this;
	_waypointIDs pushback 28;
	_this setWaypointType "MOVE";
};

private _item29 = [];
if (_layer2) then {
	_item29 = _item2 addWaypoint [[3805.0,6880.0,0],0];
	_this = _item29;
	_waypoints pushback _this;
	_waypointIDs pushback 29;
	_this setWaypointType "MOVE";
};

private _item30 = [];
if (_layer2) then {
	_item30 = _item2 addWaypoint [[3725.0,6885.0,0],0];
	_this = _item30;
	_waypoints pushback _this;
	_waypointIDs pushback 30;
	_this setWaypointType "MOVE";
};

private _item31 = [];
if (_layer2) then {
	_item31 = _item2 addWaypoint [[3731.5,6952.6,0],0];
	_this = _item31;
	_waypoints pushback _this;
	_waypointIDs pushback 31;
	_this setWaypointType "CYCLE";
};

private _item32 = [];
if (_layer2) then {
	_item32 = _item3 addWaypoint [[3740.0,6830.0,0],0];
	_this = _item32;
	_waypoints pushback _this;
	_waypointIDs pushback 32;
	_this setWaypointType "MOVE";
};

private _item33 = [];
if (_layer2) then {
	_item33 = _item3 addWaypoint [[3780.0,6860.0,0],0];
	_this = _item33;
	_waypoints pushback _this;
	_waypointIDs pushback 33;
	_this setWaypointType "MOVE";
};

private _item34 = [];
if (_layer2) then {
	_item34 = _item3 addWaypoint [[3735.0,6880.0,0],0];
	_this = _item34;
	_waypoints pushback _this;
	_waypointIDs pushback 34;
	_this setWaypointType "MOVE";
};

private _item35 = [];
if (_layer2) then {
	_item35 = _item3 addWaypoint [[3700.0,6860.0,0],0];
	_this = _item35;
	_waypoints pushback _this;
	_waypointIDs pushback 35;
	_this setWaypointType "CYCLE";
};

private _logics = [];
private _logicIDs = [];
isNil {
	if !(isNull _item6) then {
		this = _item6;
		this setVariable ["RPG_dialogueName", "Lieutenant Hale", true];
	};
	if !(isNull (leader _item4)) then {
		this = (leader _item4);
		this setVariable ["RPG_noHunt", true];
	};
	if !(isNull (leader _item5)) then {
		this = (leader _item5);
		this setVariable ["RPG_noHunt", true];
	};
};
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
