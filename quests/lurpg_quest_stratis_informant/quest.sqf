// Export of 'RPG_quest_lurpg_quest_stratis_informant.Stratis'
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer0 = (_allWhitelisted || {"traitor" in _layerWhiteList}) && {!("traitor" in _layerBlackList)};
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

private _item8 = grpNull;
if (_layer2) then {
	_item8 = createGroup east;
	_this = _item8;
	_groups pushback _this;
	_groupIDs pushback 8;
};

private _item9 = grpNull;
if (_layer2) then {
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
if (_layer0) then {
	_item10 = createAgent ["C_Man_formal_2_F",[5209.87,4993.0,0.1],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_agents pushBack _this;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setPosATL [5209.87,4993.0,0.1];
	_this setDir 330;
	lurpg_quest_stratis_informant_andreas = _this;
	_this setVehicleVarName "lurpg_quest_stratis_informant_andreas";
	_this allowDamage false;
	_this disableAI "MOVE";
	_this setName "Andreas Vellis";
};

private _item11 = objNull;
if (_layer2) then {
	_item11 = createVehicle ["Land_BagFence_Long_F",[5177.7,4981.24,0.0],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setDir 240;
	_this setPosATL [5177.7,4981.24,0.0];
};

private _item12 = objNull;
if (_layer2) then {
	_item12 = createVehicle ["Land_BagFence_Long_F",[5176.1,4984.02,0.0],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setDir 240;
	_this setPosATL [5176.1,4984.02,0.0];
};

private _item13 = objNull;
if (_layer2) then {
	_item13 = createVehicle ["Land_BagFence_Long_F",[5255.7,5033.33,0.0],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setDir 40;
	_this setPosATL [5255.7,5033.33,0.0];
};

private _item14 = objNull;
if (_layer2) then {
	_item14 = createVehicle ["Land_BagFence_Long_F",[5258.15,5031.27,0.0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setDir 40;
	_this setPosATL [5258.15,5031.27,0.0];
};

private _item15 = objNull;
if (_layer2) then {
	_item15 = createVehicle ["Land_BagFence_Long_F",[5249.52,5063.37,0.0],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setDir 20;
	_this setPosATL [5249.52,5063.37,0.0];
};

private _item16 = objNull;
if (_layer2) then {
	_item16 = createVehicle ["Land_BagFence_Long_F",[5252.53,5062.27,0.0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setDir 20;
	_this setPosATL [5252.53,5062.27,0.0];
};

private _item17 = objNull;
if (_layer2) then {
	_item17 = _item1 createUnit ["O_officer_F",[5206.0,5008.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_item1 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setPosATL [5206.0,5008.0,0.0];
	_this setDir 150;
	_this setFormDir 150;
	_this setSkill 0.4;
	_this setRank "CAPTAIN";
	lurpg_quest_stratis_informant_handler = _this;
	_this setVehicleVarName "lurpg_quest_stratis_informant_handler";
};

private _item18 = objNull;
if (_layer2) then {
	_item18 = _item1 createUnit ["O_Soldier_F",[5201.0,5005.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item18;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setPosATL [5201.0,5005.0,0.0];
	_this setDir 150;
	_this setFormDir 150;
	_this setSkill 0.4;
};

private _item19 = objNull;
if (_layer2) then {
	_item19 = _item1 createUnit ["O_Soldier_AR_F",[5212.0,5011.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setPosATL [5212.0,5011.0,0.0];
	_this setDir 150;
	_this setFormDir 150;
	_this setSkill 0.4;
};

private _item20 = objNull;
if (_layer2) then {
	_item20 = _item2 createUnit ["O_Soldier_TL_F",[5194.0,5009.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item20;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 20;
	_this setPosATL [5194.0,5009.0,0.0];
	_this setDir 326;
	_this setFormDir 326;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item21 = objNull;
if (_layer2) then {
	_item21 = _item2 createUnit ["O_Soldier_GL_F",[5198.0,5002.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosATL [5198.0,5002.0,0.0];
	_this setDir 153;
	_this setFormDir 153;
	_this setSkill 0.4;
};

private _item22 = objNull;
if (_layer2) then {
	_item22 = _item3 createUnit ["O_Soldier_F",[5232.0,5024.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_item3 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosATL [5232.0,5024.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item23 = objNull;
if (_layer2) then {
	_item23 = _item3 createUnit ["O_Soldier_LAT_F",[5238.0,5020.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosATL [5238.0,5020.0,0.0];
	_this setDir 112;
	_this setFormDir 112;
	_this setSkill 0.4;
};

private _item24 = objNull;
if (_layer2) then {
	_item24 = _item4 createUnit ["O_Soldier_TL_F",[5185.0,5030.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_item4 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosATL [5185.0,5030.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item25 = objNull;
if (_layer2) then {
	_item25 = _item4 createUnit ["O_Soldier_AR_F",[5188.0,5030.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosATL [5188.0,5030.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item26 = objNull;
if (_layer2) then {
	_item26 = _item4 createUnit ["O_Soldier_GL_F",[5191.0,5030.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosATL [5191.0,5030.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item27 = objNull;
if (_layer2) then {
	_item27 = _item4 createUnit ["O_Soldier_F",[5185.0,5027.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item27;
	_objects pushback _this;
	_objectIDs pushback 27;
	_this setPosATL [5185.0,5027.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item28 = objNull;
if (_layer2) then {
	_item28 = _item5 createUnit ["O_soldier_M_F",[5179.5,4984.13,0.0],[],0,"CAN_COLLIDE"];
	_this = _item28;
	_item5 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 28;
	_this setPosATL [5179.5,4984.13,0.0];
	_this setDir 240;
	_this setFormDir 240;
	_this setSkill 0.4;
};

private _item29 = objNull;
if (_layer2) then {
	_item29 = _item6 createUnit ["O_Soldier_AR_F",[5255.0,5030.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item29;
	_item6 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 29;
	_this setPosATL [5255.0,5030.0,0.0];
	_this setDir 40;
	_this setFormDir 40;
	_this setSkill 0.4;
};

private _item30 = objNull;
if (_layer2) then {
	_item30 = createVehicle ["O_HMG_01_high_F",[5247.7,5058.07,0],[],0,"CAN_COLLIDE"];
	_this = _item30;
	_objects pushback _this;
	_objectIDs pushback 30;
	_this setDir 20;
	_this setPosATL [5247.7,5058.07,0.2];
};

private _item31 = objNull;
if (_layer2) then {
	_item31 = _item7 createUnit ["O_Soldier_F",[5250.7,5058.07,0.0],[],0,"CAN_COLLIDE"];
	_this = _item31;
	_item7 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 31;
	_this setPosATL [5250.7,5058.07,0.0];
	_this setDir 20;
	_this setFormDir 20;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item32 = objNull;
if (_layer2) then {
	_item32 = createVehicle ["O_MRAP_02_hmg_F",[5215.07,5008.0,0],[],0,"CAN_COLLIDE"];
	_this = _item32;
	_objects pushback _this;
	_objectIDs pushback 32;
	_this setDir 245;
	_this setPosATL [5215.07,5008.0,0.2];
};

private _item33 = objNull;
if (_layer2) then {
	_item33 = createVehicle ["O_G_Offroad_01_armed_F",[5217.0,5025.73,0],[],0,"CAN_COLLIDE"];
	_this = _item33;
	_objects pushback _this;
	_objectIDs pushback 33;
	_this setDir 245;
	_this setPosATL [5217.0,5025.73,0.2];
};

private _triggers = [];
private _triggerIDs = [];
private _item34 = objNull;
if (_layer1) then {
	_item34 = createTrigger ["EmptyDetector",[5215,5005,0],true];
	_this = _item34;
	_triggers pushback _this;
	_triggerIDs pushback 34;
	_this setTriggerArea [380,380,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_informant_main = _this;
	_this setVehicleVarName "RPG_quest_lurpg_quest_stratis_informant_main";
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
	_item5 setBehaviour "AWARE";
	_item5 setSpeedMode "LIMITED";
	_item5 enableDynamicSimulation true;
};
if (!isNull _item6) then {
	_item6 setBehaviour "AWARE";
	_item6 setSpeedMode "LIMITED";
	_item6 enableDynamicSimulation true;
};
if (!isNull _item7) then {
	_item7 setBehaviour "AWARE";
	_item7 setSpeedMode "LIMITED";
	_item7 enableDynamicSimulation true;
};
if (!isNull _item8) then {
	_item8 setBehaviour "SAFE";
	_item8 setSpeedMode "LIMITED";
	_item8 enableDynamicSimulation true;
};
if (!isNull _item9) then {
	_item9 setBehaviour "SAFE";
	_item9 setSpeedMode "LIMITED";
	_item9 enableDynamicSimulation true;
};
// Crews
if (!isNull _item31 && {!isNull _item30}) then {_item31 moveInTurret [_item30,[0]]};
private _waypoints = [];
private _waypointIDs = [];
private _item35 = [];
if (_layer2) then {
	_item35 = _item4 addWaypoint [[5245.0,5050.0,0],0];
	_this = _item35;
	_waypoints pushback _this;
	_waypointIDs pushback 35;
	_this setWaypointType "MOVE";
};

private _item36 = [];
if (_layer2) then {
	_item36 = _item4 addWaypoint [[5250.0,4995.0,0],0];
	_this = _item36;
	_waypoints pushback _this;
	_waypointIDs pushback 36;
	_this setWaypointType "MOVE";
};

private _item37 = [];
if (_layer2) then {
	_item37 = _item4 addWaypoint [[5190.0,4975.0,0],0];
	_this = _item37;
	_waypoints pushback _this;
	_waypointIDs pushback 37;
	_this setWaypointType "MOVE";
};

private _item38 = [];
if (_layer2) then {
	_item38 = _item4 addWaypoint [[5185.0,5030.0,0],0];
	_this = _item38;
	_waypoints pushback _this;
	_waypointIDs pushback 38;
	_this setWaypointType "CYCLE";
};

private _logics = [];
private _logicIDs = [];
isNil {
	if !(isNull _item10) then {
		this = _item10;
		this setVariable ["RPG_dialogueName", "Andreas Vellis", true];
	};
	if !(isNull _item30) then {
		this = _item30;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull _item32) then {
		this = _item32;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull _item33) then {
		this = _item33;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull (leader _item5)) then {
		this = (leader _item5);
		this setVariable ["RPG_noHunt", true];
	};
	if !(isNull (leader _item6)) then {
		this = (leader _item6);
		this setVariable ["RPG_noHunt", true];
	};
};
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
