// Export of 'RPG_quest_lurpg_quest_stratis_smugglers.Stratis'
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

private _item7 = grpNull;
if (_layer0) then {
	_item7 = createGroup east;
	_this = _item7;
	_groups pushback _this;
	_groupIDs pushback 7;
};

private _objects = [];
private _objectIDs = [];
private _units = [];
private _agents = [];
private _item8 = objNull;
if (_layer0) then {
	_item8 = createVehicle ["Land_BagFence_Long_F",[4077.32,7447.9,0.0],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setDir 260;
	_this setPosATL [4077.32,7447.9,0.0];
};

private _item9 = objNull;
if (_layer0) then {
	_item9 = createVehicle ["Land_BagFence_Long_F",[4076.77,7451.05,0.0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setDir 260;
	_this setPosATL [4076.77,7451.05,0.0];
};

private _item10 = objNull;
if (_layer0) then {
	_item10 = createVehicle ["Land_CargoBox_V1_F",[4108.0,7488.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setDir 20;
	_this setPosATL [4108.0,7488.0,0.0];
};

private _item11 = objNull;
if (_layer0) then {
	_item11 = createVehicle ["Land_CargoBox_V1_F",[4105.0,7490.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setDir 20;
	_this setPosATL [4105.0,7490.0,0.0];
};

private _item12 = objNull;
if (_layer0) then {
	_item12 = createVehicle ["Land_CargoBox_V1_F",[4110.0,7492.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setDir 20;
	_this setPosATL [4110.0,7492.0,0.0];
};

private _item13 = objNull;
if (_layer0) then {
	_item13 = createVehicle ["Land_Pallets_stack_F",[4102.0,7494.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setDir 70;
	_this setPosATL [4102.0,7494.0,0.0];
};

private _item14 = objNull;
if (_layer0) then {
	_item14 = createVehicle ["Land_Campfire_F",[4097.0,7475.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setDir 0;
	_this setPosATL [4097.0,7475.0,0.0];
};

private _item15 = objNull;
if (_layer0) then {
	_item15 = createVehicle ["Land_Sleeping_bag_F",[3980.0,7434.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setDir 40;
	_this setPosATL [3980.0,7434.0,0.0];
};

private _item16 = objNull;
if (_layer0) then {
	_item16 = createVehicle ["Land_Campfire_F",[3984.0,7424.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setDir 0;
	_this setPosATL [3984.0,7424.0,0.0];
};

private _item17 = objNull;
if (_layer0) then {
	_item17 = _item1 createUnit ["O_Soldier_TL_F",[4100.0,7483.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_item1 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setPosATL [4100.0,7483.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item18 = objNull;
if (_layer0) then {
	_item18 = _item1 createUnit ["O_Soldier_F",[4094.0,7475.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item18;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setPosATL [4094.0,7475.0,0.0];
	_this setDir 243;
	_this setFormDir 243;
	_this setSkill 0.4;
};

private _item19 = objNull;
if (_layer0) then {
	_item19 = _item2 createUnit ["O_Soldier_AR_F",[4091.0,7500.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setPosATL [4091.0,7500.0,0.0];
	_this setDir 270;
	_this setFormDir 270;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item20 = objNull;
if (_layer0) then {
	_item20 = _item2 createUnit ["O_Soldier_GL_F",[4100.0,7502.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item20;
	_objects pushback _this;
	_objectIDs pushback 20;
	_this setPosATL [4100.0,7502.0,0.0];
	_this setDir 68;
	_this setFormDir 68;
	_this setSkill 0.4;
};

private _item21 = objNull;
if (_layer0) then {
	_item21 = _item3 createUnit ["O_Soldier_TL_F",[4085.0,7515.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_item3 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosATL [4085.0,7515.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item22 = objNull;
if (_layer0) then {
	_item22 = _item3 createUnit ["O_Soldier_F",[4087.0,7516.73,0.0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosATL [4087.0,7516.73,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item23 = objNull;
if (_layer0) then {
	_item23 = _item3 createUnit ["O_Soldier_LAT_F",[4090.5,7514.13,0.0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosATL [4090.5,7514.13,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item24 = objNull;
if (_layer0) then {
	_item24 = _item4 createUnit ["O_Soldier_AR_F",[4080.0,7450.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_item4 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosATL [4080.0,7450.0,0.0];
	_this setDir 260;
	_this setFormDir 260;
	_this setSkill 0.4;
};

private _item25 = objNull;
if (_layer0) then {
	_item25 = _item5 createUnit ["O_sniper_F",[3992.0,7440.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_item5 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosATL [3992.0,7440.0,0.0];
	_this setDir 80;
	_this setFormDir 80;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item26 = objNull;
if (_layer0) then {
	_item26 = _item5 createUnit ["O_spotter_F",[3990.0,7436.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosATL [3990.0,7436.0,0.0];
	_this setDir 80;
	_this setFormDir 80;
	_this setSkill 0.4;
};

private _item27 = objNull;
if (_layer0) then {
	_item27 = _item6 createUnit ["O_Soldier_TL_F",[3982.0,7428.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item27;
	_item6 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 27;
	_this setPosATL [3982.0,7428.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item28 = objNull;
if (_layer0) then {
	_item28 = _item6 createUnit ["O_Soldier_F",[3977.0,7432.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item28;
	_objects pushback _this;
	_objectIDs pushback 28;
	_this setPosATL [3977.0,7432.0,0.0];
	_this setDir 309;
	_this setFormDir 309;
	_this setSkill 0.4;
};

private _item29 = objNull;
if (_layer0) then {
	_item29 = _item7 createUnit ["O_Soldier_TL_F",[3997.0,7460.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item29;
	_item7 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 29;
	_this setPosATL [3997.0,7460.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item30 = objNull;
if (_layer0) then {
	_item30 = _item7 createUnit ["O_Soldier_AR_F",[3996.31,7457.94,0.0],[],0,"CAN_COLLIDE"];
	_this = _item30;
	_objects pushback _this;
	_objectIDs pushback 30;
	_this setPosATL [3996.31,7457.94,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item31 = objNull;
if (_layer0) then {
	_item31 = _item7 createUnit ["O_Soldier_F",[3996.22,7462.08,0.0],[],0,"CAN_COLLIDE"];
	_this = _item31;
	_objects pushback _this;
	_objectIDs pushback 31;
	_this setPosATL [3996.22,7462.08,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _triggers = [];
private _triggerIDs = [];
private _item32 = objNull;
if (_layer0) then {
	_item32 = createTrigger ["EmptyDetector",[4070,7465,0],true];
	_this = _item32;
	_triggers pushback _this;
	_triggerIDs pushback 32;
	_this setTriggerArea [320,320,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_smugglers_main = _this;
	_this setVehicleVarName "RPG_quest_lurpg_quest_stratis_smugglers_main";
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
if (!isNull _item6) then {
	_item6 setBehaviour "SAFE";
	_item6 setSpeedMode "LIMITED";
	_item6 enableDynamicSimulation true;
};
if (!isNull _item7) then {
	_item7 setBehaviour "SAFE";
	_item7 setSpeedMode "LIMITED";
	_item7 enableDynamicSimulation true;
};
// Crews
private _waypoints = [];
private _waypointIDs = [];
private _item33 = [];
if (_layer0) then {
	_item33 = _item3 addWaypoint [[4100.0,7535.0,0],0];
	_this = _item33;
	_waypoints pushback _this;
	_waypointIDs pushback 33;
	_this setWaypointType "MOVE";
};

private _item34 = [];
if (_layer0) then {
	_item34 = _item3 addWaypoint [[4070.0,7495.0,0],0];
	_this = _item34;
	_waypoints pushback _this;
	_waypointIDs pushback 34;
	_this setWaypointType "MOVE";
};

private _item35 = [];
if (_layer0) then {
	_item35 = _item3 addWaypoint [[4056.14,7468.96,0],0];
	_this = _item35;
	_waypoints pushback _this;
	_waypointIDs pushback 35;
	_this setWaypointType "MOVE";
};

private _item36 = [];
if (_layer0) then {
	_item36 = _item3 addWaypoint [[4085.0,7515.0,0],0];
	_this = _item36;
	_waypoints pushback _this;
	_waypointIDs pushback 36;
	_this setWaypointType "CYCLE";
};

private _item37 = [];
if (_layer0) then {
	_item37 = _item7 addWaypoint [[3966.0,7476.73,0],0];
	_this = _item37;
	_waypoints pushback _this;
	_waypointIDs pushback 37;
	_this setWaypointType "MOVE";
};

private _item38 = [];
if (_layer0) then {
	_item38 = _item7 addWaypoint [[3960.0,7425.0,0],0];
	_this = _item38;
	_waypoints pushback _this;
	_waypointIDs pushback 38;
	_this setWaypointType "MOVE";
};

private _item39 = [];
if (_layer0) then {
	_item39 = _item7 addWaypoint [[4025.0,7420.0,0],0];
	_this = _item39;
	_waypoints pushback _this;
	_waypointIDs pushback 39;
	_this setWaypointType "MOVE";
};

private _item40 = [];
if (_layer0) then {
	_item40 = _item7 addWaypoint [[3997.0,7460.0,0],0];
	_this = _item40;
	_waypoints pushback _this;
	_waypointIDs pushback 40;
	_this setWaypointType "CYCLE";
};

private _logics = [];
private _logicIDs = [];
isNil {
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
