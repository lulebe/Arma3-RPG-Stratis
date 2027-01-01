// Export of 'RPG_quest_lurpg_quest_stratis_jammer.Stratis'
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer0 = (_allWhitelisted || {"bootstrap" in _layerWhiteList}) && {!("bootstrap" in _layerBlackList)};
private _layer1 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};
private _markers = [];
private _markerIDs = [];
private _groups = [];
private _groupIDs = [];
private _item1 = grpNull;
if (_layer1) then {
	_item1 = createGroup east;
	_this = _item1;
	_groups pushback _this;
	_groupIDs pushback 1;
};

private _item2 = grpNull;
if (_layer1) then {
	_item2 = createGroup east;
	_this = _item2;
	_groups pushback _this;
	_groupIDs pushback 2;
};

private _item3 = grpNull;
if (_layer1) then {
	_item3 = createGroup east;
	_this = _item3;
	_groups pushback _this;
	_groupIDs pushback 3;
};

private _item4 = grpNull;
if (_layer1) then {
	_item4 = createGroup east;
	_this = _item4;
	_groups pushback _this;
	_groupIDs pushback 4;
};

private _item5 = grpNull;
if (_layer1) then {
	_item5 = createGroup east;
	_this = _item5;
	_groups pushback _this;
	_groupIDs pushback 5;
};

private _item6 = grpNull;
if (_layer1) then {
	_item6 = createGroup east;
	_this = _item6;
	_groups pushback _this;
	_groupIDs pushback 6;
};

private _item7 = grpNull;
if (_layer1) then {
	_item7 = createGroup east;
	_this = _item7;
	_groups pushback _this;
	_groupIDs pushback 7;
};

private _item8 = grpNull;
if (_layer1) then {
	_item8 = createGroup east;
	_this = _item8;
	_groups pushback _this;
	_groupIDs pushback 8;
};

private _item9 = grpNull;
if (_layer1) then {
	_item9 = createGroup east;
	_this = _item9;
	_groups pushback _this;
	_groupIDs pushback 9;
};

private _objects = [];
private _objectIDs = [];
private _units = [];
private _agents = [];
private _item10 = objNull;
if (_layer1) then {
	_item10 = createVehicle ["Land_DataTerminal_01_F",[4351.48,3865.05,0.0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setDir 180;
	_this setPosATL [4351.48,3865.05,0.0];
	lurpg_quest_stratis_jammer_terminal = _this;
	_this setVehicleVarName "lurpg_quest_stratis_jammer_terminal";
	_this allowDamage false;
};

private _item11 = objNull;
if (_layer1) then {
	_item11 = createVehicle ["Land_PortableGenerator_01_F",[4352.96,3863.1,0.0],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setDir 90;
	_this setPosATL [4352.96,3863.1,0.0];
	_this allowDamage false;
};

private _item12 = objNull;
if (_layer1) then {
	_item12 = createVehicle ["Land_BagFence_Long_F",[4313.89,3789.6,0.0],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setDir 210;
	_this setPosATL [4313.89,3789.6,0.0];
};

private _item13 = objNull;
if (_layer1) then {
	_item13 = createVehicle ["Land_BagFence_Long_F",[4311.11,3791.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setDir 210;
	_this setPosATL [4311.11,3791.2,0.0];
};

private _item14 = objNull;
if (_layer1) then {
	_item14 = createVehicle ["Land_BagFence_Long_F",[4389.23,3753.05,0.0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setDir 100;
	_this setPosATL [4389.23,3753.05,0.0];
};

private _item15 = objNull;
if (_layer1) then {
	_item15 = createVehicle ["Land_BagFence_Long_F",[4388.68,3749.9,0.0],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setDir 100;
	_this setPosATL [4388.68,3749.9,0.0];
};

private _item16 = objNull;
if (_layer1) then {
	_item16 = createVehicle ["Land_BagFence_Long_F",[4297.6,3898.38,0.0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setDir 300;
	_this setPosATL [4297.6,3898.38,0.0];
};

private _item17 = objNull;
if (_layer1) then {
	_item17 = createVehicle ["Land_BagFence_Long_F",[4299.2,3901.16,0.0],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setDir 300;
	_this setPosATL [4299.2,3901.16,0.0];
};

private _item18 = objNull;
if (_layer1) then {
	_item18 = _item1 createUnit ["O_Soldier_TL_F",[4346.0,3862.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item18;
	_item1 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setPosATL [4346.0,3862.0,0.0];
	_this setDir 270;
	_this setFormDir 270;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item19 = objNull;
if (_layer1) then {
	_item19 = _item1 createUnit ["O_Soldier_F",[4356.0,3859.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setPosATL [4356.0,3859.0,0.0];
	_this setDir 113;
	_this setFormDir 113;
	_this setSkill 0.4;
};

private _item20 = objNull;
if (_layer1) then {
	_item20 = _item2 createUnit ["O_Soldier_F",[4321.96,3781.14,0.0],[],0,"CAN_COLLIDE"];
	_this = _item20;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 20;
	_this setPosATL [4321.96,3781.14,0.0];
	_this setDir 304;
	_this setFormDir 304;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item21 = objNull;
if (_layer1) then {
	_item21 = _item2 createUnit ["O_Soldier_AR_F",[4325.65,3776.28,0.0],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosATL [4325.65,3776.28,0.0];
	_this setDir 135;
	_this setFormDir 135;
	_this setSkill 0.4;
};

private _item22 = objNull;
if (_layer1) then {
	_item22 = createVehicle ["O_HMG_01_high_F",[4317.0,3793.0,0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setDir 210;
	_this setPosATL [4317.0,3793.0,0.2];
};

private _item23 = objNull;
if (_layer1) then {
	_item23 = _item3 createUnit ["O_Soldier_F",[4320.0,3793.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_item3 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosATL [4320.0,3793.0,0.0];
	_this setDir 210;
	_this setFormDir 210;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item24 = objNull;
if (_layer1) then {
	_item24 = _item4 createUnit ["O_Soldier_SL_F",[4359.48,3793.02,0.0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_item4 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosATL [4359.48,3793.02,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item25 = objNull;
if (_layer1) then {
	_item25 = _item4 createUnit ["O_medic_F",[4361.14,3791.4,0.0],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosATL [4361.14,3791.4,0.0];
	_this setDir 112;
	_this setFormDir 112;
	_this setSkill 0.4;
};

private _item26 = objNull;
if (_layer1) then {
	_item26 = _item4 createUnit ["O_Soldier_F",[4349.8,3799.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosATL [4349.8,3799.0,0.0];
	_this setDir 248;
	_this setFormDir 248;
	_this setSkill 0.4;
};

private _item27 = objNull;
if (_layer1) then {
	_item27 = _item4 createUnit ["O_Soldier_GL_F",[4371.0,3792.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item27;
	_objects pushback _this;
	_objectIDs pushback 27;
	_this setPosATL [4371.0,3792.0,0.0];
	_this setDir 180;
	_this setFormDir 180;
	_this setSkill 0.4;
};

private _item28 = objNull;
if (_layer1) then {
	_item28 = _item5 createUnit ["O_Soldier_TL_F",[4300.0,3920.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item28;
	_item5 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 28;
	_this setPosATL [4300.0,3920.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item29 = objNull;
if (_layer1) then {
	_item29 = _item5 createUnit ["O_Soldier_AR_F",[4303.0,3920.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item29;
	_objects pushback _this;
	_objectIDs pushback 29;
	_this setPosATL [4303.0,3920.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item30 = objNull;
if (_layer1) then {
	_item30 = _item5 createUnit ["O_Soldier_GL_F",[4306.0,3920.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item30;
	_objects pushback _this;
	_objectIDs pushback 30;
	_this setPosATL [4306.0,3920.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item31 = objNull;
if (_layer1) then {
	_item31 = _item5 createUnit ["O_Soldier_F",[4300.0,3917.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item31;
	_objects pushback _this;
	_objectIDs pushback 31;
	_this setPosATL [4300.0,3917.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item32 = objNull;
if (_layer1) then {
	_item32 = _item6 createUnit ["O_Soldier_TL_F",[4373.73,3791.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item32;
	_item6 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 32;
	_this setPosATL [4373.73,3791.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item33 = objNull;
if (_layer1) then {
	_item33 = _item6 createUnit ["O_Soldier_LAT_F",[4376.73,3791.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item33;
	_objects pushback _this;
	_objectIDs pushback 33;
	_this setPosATL [4376.73,3791.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item34 = objNull;
if (_layer1) then {
	_item34 = _item6 createUnit ["O_Soldier_F",[4379.73,3791.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item34;
	_objects pushback _this;
	_objectIDs pushback 34;
	_this setPosATL [4379.73,3791.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item35 = objNull;
if (_layer1) then {
	_item35 = _item7 createUnit ["O_soldier_M_F",[4386.0,3752.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item35;
	_item7 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 35;
	_this setPosATL [4386.0,3752.0,0.0];
	_this setDir 100;
	_this setFormDir 100;
	_this setSkill 0.4;
};

private _item36 = objNull;
if (_layer1) then {
	_item36 = _item8 createUnit ["O_soldier_M_F",[4301.0,3898.27,0.0],[],0,"CAN_COLLIDE"];
	_this = _item36;
	_item8 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 36;
	_this setPosATL [4301.0,3898.27,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
};

private _item37 = objNull;
if (_layer1) then {
	_item37 = _item9 createUnit ["O_Soldier_F",[4332.96,3815.94,1.09],[],0,"CAN_COLLIDE"];
	_this = _item37;
	_item9 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 37;
	_this setPosATL [4332.96,3815.94,1.09];
	_this setDir 265;
	_this setFormDir 265;
	_this setSkill 0.4;
	_this setUnitPos "UP";
};

private _item38 = objNull;
if (_layer1) then {
	_item38 = _item9 createUnit ["O_Soldier_GL_F",[4347.63,3803.38,0.79],[],0,"CAN_COLLIDE"];
	_this = _item38;
	_objects pushback _this;
	_objectIDs pushback 38;
	_this setPosATL [4347.63,3803.38,0.79];
	_this setDir 200;
	_this setFormDir 200;
	_this setSkill 0.4;
	_this setUnitPos "UP";
};

private _triggers = [];
private _triggerIDs = [];
private _item39 = objNull;
if (_layer0) then {
	_item39 = createTrigger ["EmptyDetector",[4355,3815,0],true];
	_this = _item39;
	_triggers pushback _this;
	_triggerIDs pushback 39;
	_this setTriggerArea [420,420,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_jammer_main = _this;
	_this setVehicleVarName "RPG_quest_lurpg_quest_stratis_jammer_main";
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
	_item6 setBehaviour "SAFE";
	_item6 setSpeedMode "LIMITED";
	_item6 enableDynamicSimulation true;
};
if (!isNull _item7) then {
	_item7 setBehaviour "AWARE";
	_item7 setSpeedMode "LIMITED";
	_item7 enableDynamicSimulation true;
};
if (!isNull _item8) then {
	_item8 setBehaviour "AWARE";
	_item8 setSpeedMode "LIMITED";
	_item8 enableDynamicSimulation true;
};
if (!isNull _item9) then {
	_item9 setBehaviour "SAFE";
	_item9 setSpeedMode "LIMITED";
	_item9 enableDynamicSimulation true;
};
// Crews
if (!isNull _item23 && {!isNull _item22}) then {_item23 moveInTurret [_item22,[0]]};
private _waypoints = [];
private _waypointIDs = [];
private _item40 = [];
if (_layer1) then {
	_item40 = _item5 addWaypoint [[4395.0,3915.0,0],0];
	_this = _item40;
	_waypoints pushback _this;
	_waypointIDs pushback 40;
	_this setWaypointType "MOVE";
};

private _item41 = [];
if (_layer1) then {
	_item41 = _item5 addWaypoint [[4392.0,3860.0,0],0];
	_this = _item41;
	_waypoints pushback _this;
	_waypointIDs pushback 41;
	_this setWaypointType "MOVE";
};

private _item42 = [];
if (_layer1) then {
	_item42 = _item5 addWaypoint [[4290.0,3868.0,0],0];
	_this = _item42;
	_waypoints pushback _this;
	_waypointIDs pushback 42;
	_this setWaypointType "MOVE";
};

private _item43 = [];
if (_layer1) then {
	_item43 = _item5 addWaypoint [[4300.0,3920.0,0],0];
	_this = _item43;
	_waypoints pushback _this;
	_waypointIDs pushback 43;
	_this setWaypointType "CYCLE";
};

private _item44 = [];
if (_layer1) then {
	_item44 = _item6 addWaypoint [[4370.45,3730.24,0],0];
	_this = _item44;
	_waypoints pushback _this;
	_waypointIDs pushback 44;
	_this setWaypointType "MOVE";
};

private _item45 = [];
if (_layer1) then {
	_item45 = _item6 addWaypoint [[4320.0,3746.0,0],0];
	_this = _item45;
	_waypoints pushback _this;
	_waypointIDs pushback 45;
	_this setWaypointType "MOVE";
};

private _item46 = [];
if (_layer1) then {
	_item46 = _item6 addWaypoint [[4340.0,3795.0,0],0];
	_this = _item46;
	_waypoints pushback _this;
	_waypointIDs pushback 46;
	_this setWaypointType "MOVE";
};

private _item47 = [];
if (_layer1) then {
	_item47 = _item6 addWaypoint [[4372.0,3792.0,0],0];
	_this = _item47;
	_waypoints pushback _this;
	_waypointIDs pushback 47;
	_this setWaypointType "CYCLE";
};

private _logics = [];
private _logicIDs = [];
isNil {
	if !(isNull _item22) then {
		this = _item22;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull (leader _item7)) then {
		this = (leader _item7);
		this setVariable ["RPG_noHunt", true];
	};
	if !(isNull (leader _item8)) then {
		this = (leader _item8);
		this setVariable ["RPG_noHunt", true];
	};
};
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
