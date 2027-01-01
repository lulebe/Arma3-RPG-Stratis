// Export of 'RPG_quest_lurpg_quest_stratis_factory.Stratis'
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer0 = (_allWhitelisted || {"owner" in _layerWhiteList}) && {!("owner" in _layerBlackList)};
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

private _item6 = grpNull;
if (_layer2) then {
	_item6 = createGroup east;
	_this = _item6;
	_groups pushback _this;
	_groupIDs pushback 6;
};

private _item7 = grpNull;
if (_layer2) then {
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
	_item8 = createAgent ["C_Man_UtilityWorker_01_F",[4383.0,6702.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_agents pushBack _this;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setPosATL [4383.0,6702.0,0.0];
	_this setDir 40;
	lurpg_quest_stratis_factory_owner = _this;
	_this setVehicleVarName "lurpg_quest_stratis_factory_owner";
	_this allowDamage false;
	_this disableAI "MOVE";
	_this setName "Nikos Ferrou";
};

private _item9 = objNull;
if (_layer2) then {
	_item9 = createVehicle ["Land_PortableGenerator_01_F",[4491.44,6790.48,0.0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setDir 90;
	_this setPosATL [4491.44,6790.48,0.0];
	lurpg_quest_stratis_factory_generator = _this;
	_this setVehicleVarName "lurpg_quest_stratis_factory_generator";
	_this allowDamage false;
};

private _item10 = objNull;
if (_layer2) then {
	_item10 = createVehicle ["Land_Pallets_stack_F",[4496.0,6790.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setDir 10;
	_this setPosATL [4496.0,6790.0,0.0];
};

private _item11 = objNull;
if (_layer2) then {
	_item11 = createVehicle ["Land_Pallets_stack_F",[4499.0,6789.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setDir 10;
	_this setPosATL [4499.0,6789.0,0.0];
};

private _item12 = objNull;
if (_layer2) then {
	_item12 = createVehicle ["Land_Pallets_stack_F",[4521.0,6790.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setDir 10;
	_this setPosATL [4521.0,6790.0,0.0];
};

private _item13 = objNull;
if (_layer2) then {
	_item13 = createVehicle ["Land_MetalBarrel_F",[4493.46,6791.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setDir 0;
	_this setPosATL [4493.46,6791.0,0.0];
};

private _item14 = objNull;
if (_layer2) then {
	_item14 = createVehicle ["Land_MetalBarrel_F",[4493.5,6788.54,0.0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setDir 0;
	_this setPosATL [4493.5,6788.54,0.0];
};

private _item15 = objNull;
if (_layer2) then {
	_item15 = createVehicle ["Land_MetalBarrel_F",[4522.95,6791.04,0.0],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setDir 0;
	_this setPosATL [4522.95,6791.04,0.0];
};

private _item16 = objNull;
if (_layer2) then {
	_item16 = createVehicle ["Land_BagFence_Long_F",[4466.73,6764.85,0.0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setDir 230;
	_this setPosATL [4466.73,6764.85,0.0];
};

private _item17 = objNull;
if (_layer2) then {
	_item17 = createVehicle ["Land_BagFence_Long_F",[4464.67,6767.3,0.0],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setDir 230;
	_this setPosATL [4464.67,6767.3,0.0];
};

private _item18 = objNull;
if (_layer2) then {
	_item18 = _item1 createUnit ["O_Soldier_TL_F",[4515.06,6799.74,1.27],[],0,"CAN_COLLIDE"];
	_this = _item18;
	_item1 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setPosATL [4515.06,6799.74,1.27];
	_this setDir 180;
	_this setFormDir 180;
	_this setSkill 0.4;
	_this setUnitPos "UP";
};

private _item19 = objNull;
if (_layer2) then {
	_item19 = _item1 createUnit ["O_soldier_M_F",[4516.23,6796.66,4.41],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setPosATL [4516.23,6796.66,4.41];
	_this setDir 250;
	_this setFormDir 250;
	_this setSkill 0.4;
	_this setUnitPos "UP";
};

private _item20 = objNull;
if (_layer2) then {
	_item20 = _item2 createUnit ["O_Soldier_F",[4494.0,6780.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item20;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 20;
	_this setPosATL [4494.0,6780.0,0.0];
	_this setDir 288;
	_this setFormDir 288;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item21 = objNull;
if (_layer2) then {
	_item21 = _item2 createUnit ["O_Soldier_GL_F",[4506.0,6778.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosATL [4506.0,6778.0,0.0];
	_this setDir 90;
	_this setFormDir 90;
	_this setSkill 0.4;
};

private _item22 = objNull;
if (_layer2) then {
	_item22 = _item3 createUnit ["O_Soldier_SL_F",[4503.44,6791.18,0.0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_item3 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosATL [4503.44,6791.18,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item23 = objNull;
if (_layer2) then {
	_item23 = _item3 createUnit ["O_medic_F",[4507.5,6791.13,0.0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosATL [4507.5,6791.13,0.0];
	_this setDir 135;
	_this setFormDir 135;
	_this setSkill 0.4;
};

private _item24 = objNull;
if (_layer2) then {
	_item24 = _item3 createUnit ["O_Soldier_F",[4500.0,6791.27,0.0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosATL [4500.0,6791.27,0.0];
	_this setDir 243;
	_this setFormDir 243;
	_this setSkill 0.4;
};

private _item25 = objNull;
if (_layer2) then {
	_item25 = _item4 createUnit ["O_Soldier_TL_F",[4470.0,6775.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_item4 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosATL [4470.0,6775.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item26 = objNull;
if (_layer2) then {
	_item26 = _item4 createUnit ["O_Soldier_AR_F",[4473.0,6775.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosATL [4473.0,6775.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item27 = objNull;
if (_layer2) then {
	_item27 = _item4 createUnit ["O_Soldier_GL_F",[4476.0,6775.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item27;
	_objects pushback _this;
	_objectIDs pushback 27;
	_this setPosATL [4476.0,6775.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item28 = objNull;
if (_layer2) then {
	_item28 = _item4 createUnit ["O_Soldier_F",[4470.0,6772.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item28;
	_objects pushback _this;
	_objectIDs pushback 28;
	_this setPosATL [4470.0,6772.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item29 = objNull;
if (_layer2) then {
	_item29 = _item5 createUnit ["O_Soldier_TL_F",[4430.52,6787.95,0.0],[],0,"CAN_COLLIDE"];
	_this = _item29;
	_item5 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 29;
	_this setPosATL [4430.52,6787.95,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item30 = objNull;
if (_layer2) then {
	_item30 = _item5 createUnit ["O_Soldier_F",[4434.04,6788.86,0.0],[],0,"CAN_COLLIDE"];
	_this = _item30;
	_objects pushback _this;
	_objectIDs pushback 30;
	_this setPosATL [4434.04,6788.86,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item31 = objNull;
if (_layer2) then {
	_item31 = createVehicle ["O_HMG_01_high_F",[4468.0,6768.0,0],[],0,"CAN_COLLIDE"];
	_this = _item31;
	_objects pushback _this;
	_objectIDs pushback 31;
	_this setDir 230;
	_this setPosATL [4468.0,6768.0,0.2];
};

private _item32 = objNull;
if (_layer2) then {
	_item32 = _item6 createUnit ["O_Soldier_F",[4471.0,6768.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item32;
	_item6 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 32;
	_this setPosATL [4471.0,6768.0,0.0];
	_this setDir 230;
	_this setFormDir 230;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item33 = objNull;
if (_layer2) then {
	_item33 = createVehicle ["O_G_Offroad_01_armed_F",[4503.0,6783.0,0],[],0,"CAN_COLLIDE"];
	_this = _item33;
	_objects pushback _this;
	_objectIDs pushback 33;
	_this setDir 190;
	_this setPosATL [4503.0,6783.0,0.2];
};

private _triggers = [];
private _triggerIDs = [];
private _item34 = objNull;
if (_layer1) then {
	_item34 = createTrigger ["EmptyDetector",[4500,6800,0],true];
	_this = _item34;
	_triggers pushback _this;
	_triggerIDs pushback 34;
	_this setTriggerArea [400,400,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_factory_main = _this;
	_this setVehicleVarName "RPG_quest_lurpg_quest_stratis_factory_main";
};

// Group attributes
if (!isNull _item1) then {
	_item1 setBehaviour "AWARE";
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
if (!isNull _item7) then {
	_item7 setBehaviour "SAFE";
	_item7 setSpeedMode "LIMITED";
	_item7 enableDynamicSimulation true;
};
// Crews
if (!isNull _item32 && {!isNull _item31}) then {_item32 moveInTurret [_item31,[0]]};
private _waypoints = [];
private _waypointIDs = [];
private _item35 = [];
if (_layer2) then {
	_item35 = _item4 addWaypoint [[4540.0,6780.0,0],0];
	_this = _item35;
	_waypoints pushback _this;
	_waypointIDs pushback 35;
	_this setWaypointType "MOVE";
};

private _item36 = [];
if (_layer2) then {
	_item36 = _item4 addWaypoint [[4549.7,6798.3,0],0];
	_this = _item36;
	_waypoints pushback _this;
	_waypointIDs pushback 36;
	_this setWaypointType "MOVE";
};

private _item37 = [];
if (_layer2) then {
	_item37 = _item4 addWaypoint [[4449.57,6821.61,0],0];
	_this = _item37;
	_waypoints pushback _this;
	_waypointIDs pushback 37;
	_this setWaypointType "MOVE";
};

private _item38 = [];
if (_layer2) then {
	_item38 = _item4 addWaypoint [[4472.0,6775.0,0],0];
	_this = _item38;
	_waypoints pushback _this;
	_waypointIDs pushback 38;
	_this setWaypointType "CYCLE";
};

private _item39 = [];
if (_layer2) then {
	_item39 = _item5 addWaypoint [[4465.0,6762.0,0],0];
	_this = _item39;
	_waypoints pushback _this;
	_waypointIDs pushback 39;
	_this setWaypointType "MOVE";
};

private _item40 = [];
if (_layer2) then {
	_item40 = _item5 addWaypoint [[4502.83,6772.83,0],0];
	_this = _item40;
	_waypoints pushback _this;
	_waypointIDs pushback 40;
	_this setWaypointType "MOVE";
};

private _item41 = [];
if (_layer2) then {
	_item41 = _item5 addWaypoint [[4457.92,6780.22,0],0];
	_this = _item41;
	_waypoints pushback _this;
	_waypointIDs pushback 41;
	_this setWaypointType "MOVE";
};

private _item42 = [];
if (_layer2) then {
	_item42 = _item5 addWaypoint [[4428.96,6781.14,0],0];
	_this = _item42;
	_waypoints pushback _this;
	_waypointIDs pushback 42;
	_this setWaypointType "CYCLE";
};

private _logics = [];
private _logicIDs = [];
isNil {
	if !(isNull _item8) then {
		this = _item8;
		this setVariable ["RPG_dialogueName", "Nikos Ferrou", true]; this setVariable ["RPG_keepAfterQuest", true];
	};
	if !(isNull _item31) then {
		this = _item31;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull _item33) then {
		this = _item33;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
};
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
