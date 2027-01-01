// Export of 'RPG_quest_lurpg_quest_stratis_fisherman.Stratis'
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer0 = (_allWhitelisted || {"brother" in _layerWhiteList}) && {!("brother" in _layerBlackList)};
private _layer1 = (_allWhitelisted || {"bootstrap" in _layerWhiteList}) && {!("bootstrap" in _layerBlackList)};
private _layer2 = (_allWhitelisted || {"captive" in _layerWhiteList}) && {!("captive" in _layerBlackList)};
private _layer3 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};
private _markers = [];
private _markerIDs = [];
private _groups = [];
private _groupIDs = [];
private _item1 = grpNull;
if (_layer3) then {
	_item1 = createGroup east;
	_this = _item1;
	_groups pushback _this;
	_groupIDs pushback 1;
};

private _item2 = grpNull;
if (_layer3) then {
	_item2 = createGroup east;
	_this = _item2;
	_groups pushback _this;
	_groupIDs pushback 2;
};

private _item3 = grpNull;
if (_layer3) then {
	_item3 = createGroup east;
	_this = _item3;
	_groups pushback _this;
	_groupIDs pushback 3;
};

private _item4 = grpNull;
if (_layer3) then {
	_item4 = createGroup east;
	_this = _item4;
	_groups pushback _this;
	_groupIDs pushback 4;
};

private _item5 = grpNull;
if (_layer3) then {
	_item5 = createGroup east;
	_this = _item5;
	_groups pushback _this;
	_groupIDs pushback 5;
};

private _item6 = grpNull;
if (_layer3) then {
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
	_item7 = createAgent ["C_man_polo_1_F",[2029.0,2700.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item7;
	_agents pushBack _this;
	_objects pushback _this;
	_objectIDs pushback 7;
	_this setPosATL [2029.0,2700.0,0.0];
	_this setDir 300;
	lurpg_quest_stratis_fisherman_brother = _this;
	_this setVehicleVarName "lurpg_quest_stratis_fisherman_brother";
	_this allowDamage false;
	_this disableAI "MOVE";
	_this setName "Stavros";
};

private _item8 = objNull;
if (_layer2) then {
	_item8 = createAgent ["C_man_shorts_3_F",[4264.8,2687.63,0.45],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_agents pushBack _this;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setPosATL [4264.8,2687.63,0.45];
	_this setDir 150;
	lurpg_quest_stratis_fisherman_captive = _this;
	_this setVehicleVarName "lurpg_quest_stratis_fisherman_captive";
	_this allowDamage false;
	_this disableAI "MOVE";
	_this setName "Dimitris";
};

private _item9 = objNull;
if (_layer3) then {
	_item9 = createVehicle ["Land_CargoBox_V1_F",[4274.14,2661.96,0.0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setDir 340;
	_this setPosATL [4274.14,2661.96,0.0];
};

private _item10 = objNull;
if (_layer3) then {
	_item10 = createVehicle ["Land_CargoBox_V1_F",[4278.17,2659.17,0.0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setDir 340;
	_this setPosATL [4278.17,2659.17,0.0];
};

private _item11 = objNull;
if (_layer3) then {
	_item11 = createVehicle ["Land_Campfire_F",[4274.0,2683.73,0.0],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setDir 0;
	_this setPosATL [4274.0,2683.73,0.0];
};

private _item12 = objNull;
if (_layer3) then {
	_item12 = _item1 createUnit ["O_Soldier_F",[4259.81,2687.28,0.39],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_item1 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setPosATL [4259.81,2687.28,0.39];
	_this setDir 60;
	_this setFormDir 60;
	_this setSkill 0.4;
	_this setUnitPos "UP";
};

private _item13 = objNull;
if (_layer3) then {
	_item13 = _item2 createUnit ["O_Soldier_SL_F",[4272.0,2689.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setPosATL [4272.0,2689.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item14 = objNull;
if (_layer3) then {
	_item14 = _item2 createUnit ["O_Soldier_F",[4276.0,2682.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setPosATL [4276.0,2682.0,0.0];
	_this setDir 135;
	_this setFormDir 135;
	_this setSkill 0.4;
};

private _item15 = objNull;
if (_layer3) then {
	_item15 = _item3 createUnit ["O_Soldier_AR_F",[4276.96,2662.14,0.0],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_item3 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setPosATL [4276.96,2662.14,0.0];
	_this setDir 236;
	_this setFormDir 236;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item16 = objNull;
if (_layer3) then {
	_item16 = _item3 createUnit ["O_Soldier_F",[4287.05,2660.36,0.0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setPosATL [4287.05,2660.36,0.0];
	_this setDir 117;
	_this setFormDir 117;
	_this setSkill 0.4;
};

private _item17 = objNull;
if (_layer3) then {
	_item17 = _item4 createUnit ["O_Soldier_TL_F",[4250.0,2705.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_item4 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setPosATL [4250.0,2705.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item18 = objNull;
if (_layer3) then {
	_item18 = _item4 createUnit ["O_Soldier_GL_F",[4253.0,2705.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item18;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setPosATL [4253.0,2705.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item19 = objNull;
if (_layer3) then {
	_item19 = _item4 createUnit ["O_Soldier_F",[4256.0,2705.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setPosATL [4256.0,2705.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item20 = objNull;
if (_layer3) then {
	_item20 = _item5 createUnit ["O_Soldier_TL_F",[4270.5,2735.87,0.0],[],0,"CAN_COLLIDE"];
	_this = _item20;
	_item5 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 20;
	_this setPosATL [4270.5,2735.87,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item21 = objNull;
if (_layer3) then {
	_item21 = _item5 createUnit ["O_Soldier_AR_F",[4272.5,2735.87,0.0],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosATL [4272.5,2735.87,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item22 = objNull;
if (_layer3) then {
	_item22 = _item5 createUnit ["O_Soldier_LAT_F",[4272.54,2733.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosATL [4272.54,2733.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item23 = objNull;
if (_layer3) then {
	_item23 = _item6 createUnit ["O_soldier_M_F",[4338.09,2705.88,0.0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_item6 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosATL [4338.09,2705.88,0.0];
	_this setDir 250;
	_this setFormDir 250;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _triggers = [];
private _triggerIDs = [];
private _item24 = objNull;
if (_layer1) then {
	_item24 = createTrigger ["EmptyDetector",[4276,2685,0],true];
	_this = _item24;
	_triggers pushback _this;
	_triggerIDs pushback 24;
	_this setTriggerArea [380,380,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_fisherman_main = _this;
	_this setVehicleVarName "RPG_quest_lurpg_quest_stratis_fisherman_main";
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
// Crews
private _waypoints = [];
private _waypointIDs = [];
private _item25 = [];
if (_layer3) then {
	_item25 = _item4 addWaypoint [[4282.18,2713.97,0],0];
	_this = _item25;
	_waypoints pushback _this;
	_waypointIDs pushback 25;
	_this setWaypointType "MOVE";
};

private _item26 = [];
if (_layer3) then {
	_item26 = _item4 addWaypoint [[4297.0,2678.46,0],0];
	_this = _item26;
	_waypoints pushback _this;
	_waypointIDs pushback 26;
	_this setWaypointType "MOVE";
};

private _item27 = [];
if (_layer3) then {
	_item27 = _item4 addWaypoint [[4254.48,2658.02,0],0];
	_this = _item27;
	_waypoints pushback _this;
	_waypointIDs pushback 27;
	_this setWaypointType "MOVE";
};

private _item28 = [];
if (_layer3) then {
	_item28 = _item4 addWaypoint [[4252.0,2705.0,0],0];
	_this = _item28;
	_waypoints pushback _this;
	_waypointIDs pushback 28;
	_this setWaypointType "CYCLE";
};

private _item29 = [];
if (_layer3) then {
	_item29 = _item5 addWaypoint [[4239.0,2758.27,0],0];
	_this = _item29;
	_waypoints pushback _this;
	_waypointIDs pushback 29;
	_this setWaypointType "MOVE";
};

private _item30 = [];
if (_layer3) then {
	_item30 = _item5 addWaypoint [[4289.0,2758.27,0],0];
	_this = _item30;
	_waypoints pushback _this;
	_waypointIDs pushback 30;
	_this setWaypointType "MOVE";
};

private _item31 = [];
if (_layer3) then {
	_item31 = _item5 addWaypoint [[4303.62,2742.49,0],0];
	_this = _item31;
	_waypoints pushback _this;
	_waypointIDs pushback 31;
	_this setWaypointType "MOVE";
};

private _item32 = [];
if (_layer3) then {
	_item32 = _item5 addWaypoint [[4271.73,2734.0,0],0];
	_this = _item32;
	_waypoints pushback _this;
	_waypointIDs pushback 32;
	_this setWaypointType "CYCLE";
};

private _logics = [];
private _logicIDs = [];
isNil {
	if !(isNull _item7) then {
		this = _item7;
		this setVariable ["RPG_dialogueName", "Stavros", true]; this setVariable ["RPG_keepAfterQuest", true];
	};
	if !(isNull _item8) then {
		this = _item8;
		this setVariable ["RPG_dialogueName", "Dimitris", true];
	};
	if !(isNull (leader _item6)) then {
		this = (leader _item6);
		this setVariable ["RPG_noHunt", true];
	};
};
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
