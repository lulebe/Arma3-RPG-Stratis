// Export of 'RPG_quest_lurpg_quest_stratis_colonel.Stratis'
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer0 = (_allWhitelisted || {"bootstrap" in _layerWhiteList}) && {!("bootstrap" in _layerBlackList)};
private _layer1 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};
private _layer2 = (_allWhitelisted || {"qrf" in _layerWhiteList}) && {!("qrf" in _layerBlackList)};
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

private _item10 = grpNull;
if (_layer2) then {
	_item10 = createGroup east;
	_this = _item10;
	_groups pushback _this;
	_groupIDs pushback 10;
};

private _item11 = grpNull;
if (_layer2) then {
	_item11 = createGroup east;
	_this = _item11;
	_groups pushback _this;
	_groupIDs pushback 11;
};

private _objects = [];
private _objectIDs = [];
private _units = [];
private _agents = [];
private _item12 = objNull;
if (_layer1) then {
	_item12 = createVehicle ["Land_Laptop_unfolded_F",[4989.07,5914.82,3.43],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setDir 140;
	_this setPosATL [4989.07,5914.82,3.43];
	lurpg_quest_stratis_colonel_laptop = _this;
	_this setVehicleVarName "lurpg_quest_stratis_colonel_laptop";
	_this allowDamage false;
};

private _item13 = objNull;
if (_layer1) then {
	_item13 = createVehicle ["Land_BagFence_Long_F",[5030.89,5876.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setDir 150;
	_this setPosATL [5030.89,5876.2,0.0];
};

private _item14 = objNull;
if (_layer1) then {
	_item14 = createVehicle ["Land_BagFence_Long_F",[5028.11,5874.6,0.0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setDir 150;
	_this setPosATL [5028.11,5874.6,0.0];
};

private _item15 = objNull;
if (_layer1) then {
	_item15 = createVehicle ["Land_BagFence_Long_F",[5030.52,5933.79,0.0],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setDir 60;
	_this setPosATL [5030.52,5933.79,0.0];
};

private _item16 = objNull;
if (_layer1) then {
	_item16 = createVehicle ["Land_BagFence_Long_F",[5032.12,5931.01,0.0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setDir 60;
	_this setPosATL [5032.12,5931.01,0.0];
};

private _item17 = objNull;
if (_layer1) then {
	_item17 = createVehicle ["Land_BagFence_Long_F",[4944.0,5899.67,0.0],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setDir 270;
	_this setPosATL [4944.0,5899.67,0.0];
};

private _item18 = objNull;
if (_layer1) then {
	_item18 = createVehicle ["Land_BagFence_Long_F",[4944.0,5902.87,0.0],[],0,"CAN_COLLIDE"];
	_this = _item18;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setDir 270;
	_this setPosATL [4944.0,5902.87,0.0];
};

private _item19 = objNull;
if (_layer1) then {
	_item19 = _item1 createUnit ["O_officer_F",[4981.2,5918.63,3.48],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_item1 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setPosATL [4981.2,5918.63,3.48];
	_this setDir 140;
	_this setFormDir 140;
	_this setSkill 0.4;
	_this setRank "COLONEL";
	_this setUnitPos "UP";
	lurpg_quest_stratis_colonel_officer = _this;
	_this setVehicleVarName "lurpg_quest_stratis_colonel_officer";
};

private _item20 = objNull;
if (_layer1) then {
	_item20 = _item1 createUnit ["O_Soldier_F",[4987.63,5914.39,0.83],[],0,"CAN_COLLIDE"];
	_this = _item20;
	_objects pushback _this;
	_objectIDs pushback 20;
	_this setPosATL [4987.63,5914.39,0.83];
	_this setDir 140;
	_this setFormDir 140;
	_this setSkill 0.4;
	_this setUnitPos "UP";
};

private _item21 = objNull;
if (_layer1) then {
	_item21 = _item1 createUnit ["O_Soldier_AR_F",[4981.11,5918.57,0.92],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosATL [4981.11,5918.57,0.92];
	_this setDir 140;
	_this setFormDir 140;
	_this setSkill 0.4;
	_this setUnitPos "UP";
};

private _item22 = objNull;
if (_layer1) then {
	_item22 = _item2 createUnit ["O_Soldier_SL_F",[5008.0,5908.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosATL [5008.0,5908.0,0.0];
	_this setDir 307;
	_this setFormDir 307;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item23 = objNull;
if (_layer1) then {
	_item23 = _item2 createUnit ["O_Soldier_F",[5017.0,5907.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosATL [5017.0,5907.0,0.0];
	_this setDir 68;
	_this setFormDir 68;
	_this setSkill 0.4;
};

private _item24 = objNull;
if (_layer1) then {
	_item24 = _item2 createUnit ["O_Soldier_GL_F",[5012.0,5900.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosATL [5012.0,5900.0,0.0];
	_this setDir 180;
	_this setFormDir 180;
	_this setSkill 0.4;
};

private _item25 = objNull;
if (_layer1) then {
	_item25 = _item3 createUnit ["O_Soldier_F",[5020.0,5882.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_item3 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosATL [5020.0,5882.0,0.0];
	_this setDir 214;
	_this setFormDir 214;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item26 = objNull;
if (_layer1) then {
	_item26 = _item3 createUnit ["O_Soldier_LAT_F",[5017.45,5881.9,0.0],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosATL [5017.45,5881.9,0.0];
	_this setDir 90;
	_this setFormDir 90;
	_this setSkill 0.4;
};

private _item27 = objNull;
if (_layer1) then {
	_item27 = createVehicle ["O_HMG_01_high_F",[5023.0,5869.34,0],[],0,"CAN_COLLIDE"];
	_this = _item27;
	_objects pushback _this;
	_objectIDs pushback 27;
	_this setDir 150;
	_this setPosATL [5023.0,5869.34,0.2];
};

private _item28 = objNull;
if (_layer1) then {
	_item28 = _item4 createUnit ["O_Soldier_F",[5026.0,5869.34,0.0],[],0,"CAN_COLLIDE"];
	_this = _item28;
	_item4 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 28;
	_this setPosATL [5026.0,5869.34,0.0];
	_this setDir 150;
	_this setFormDir 150;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item29 = objNull;
if (_layer1) then {
	_item29 = _item5 createUnit ["O_Soldier_TL_F",[4960.0,5960.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item29;
	_item5 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 29;
	_this setPosATL [4960.0,5960.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item30 = objNull;
if (_layer1) then {
	_item30 = _item5 createUnit ["O_Soldier_AR_F",[4962.5,5960.87,0.0],[],0,"CAN_COLLIDE"];
	_this = _item30;
	_objects pushback _this;
	_objectIDs pushback 30;
	_this setPosATL [4962.5,5960.87,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item31 = objNull;
if (_layer1) then {
	_item31 = _item5 createUnit ["O_Soldier_GL_F",[4965.48,5962.95,0.0],[],0,"CAN_COLLIDE"];
	_this = _item31;
	_objects pushback _this;
	_objectIDs pushback 31;
	_this setPosATL [4965.48,5962.95,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item32 = objNull;
if (_layer1) then {
	_item32 = _item5 createUnit ["O_Soldier_F",[4957.7,5958.93,0.0],[],0,"CAN_COLLIDE"];
	_this = _item32;
	_objects pushback _this;
	_objectIDs pushback 32;
	_this setPosATL [4957.7,5958.93,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item33 = objNull;
if (_layer1) then {
	_item33 = _item6 createUnit ["O_Soldier_TL_F",[4960.52,5881.98,0.0],[],0,"CAN_COLLIDE"];
	_this = _item33;
	_item6 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 33;
	_this setPosATL [4960.52,5881.98,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item34 = objNull;
if (_layer1) then {
	_item34 = _item6 createUnit ["O_Soldier_F",[4963.52,5881.98,0.0],[],0,"CAN_COLLIDE"];
	_this = _item34;
	_objects pushback _this;
	_objectIDs pushback 34;
	_this setPosATL [4963.52,5881.98,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item35 = objNull;
if (_layer1) then {
	_item35 = _item6 createUnit ["O_medic_F",[4966.52,5881.98,0.0],[],0,"CAN_COLLIDE"];
	_this = _item35;
	_objects pushback _this;
	_objectIDs pushback 35;
	_this setPosATL [4966.52,5881.98,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item36 = objNull;
if (_layer1) then {
	_item36 = _item7 createUnit ["O_soldier_M_F",[5028.72,5930.9,0.0],[],0,"CAN_COLLIDE"];
	_this = _item36;
	_item7 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 36;
	_this setPosATL [5028.72,5930.9,0.0];
	_this setDir 60;
	_this setFormDir 60;
	_this setSkill 0.4;
};

private _item37 = objNull;
if (_layer1) then {
	_item37 = _item8 createUnit ["O_soldier_M_F",[4947.0,5901.27,0.0],[],0,"CAN_COLLIDE"];
	_this = _item37;
	_item8 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 37;
	_this setPosATL [4947.0,5901.27,0.0];
	_this setDir 270;
	_this setFormDir 270;
	_this setSkill 0.4;
};

private _item38 = objNull;
if (_layer1) then {
	_item38 = createVehicle ["O_MRAP_02_hmg_F",[5013.88,5933.09,0],[],0,"CAN_COLLIDE"];
	_this = _item38;
	_objects pushback _this;
	_objectIDs pushback 38;
	_this setDir 220;
	_this setPosATL [5013.88,5933.09,0.2];
};

private _item39 = objNull;
if (_layer2) then {
	_item39 = _item10 createUnit ["O_Soldier_SL_F",[4754.7,5892.9,0.0],[],0,"CAN_COLLIDE"];
	_this = _item39;
	_item10 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 39;
	_this setPosATL [4754.7,5892.9,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item40 = objNull;
if (_layer2) then {
	_item40 = _item10 createUnit ["O_Soldier_AR_F",[4757.2,5890.4,0.0],[],0,"CAN_COLLIDE"];
	_this = _item40;
	_objects pushback _this;
	_objectIDs pushback 40;
	_this setPosATL [4757.2,5890.4,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
};

private _item41 = objNull;
if (_layer2) then {
	_item41 = _item10 createUnit ["O_Soldier_GL_F",[4759.7,5887.9,0.0],[],0,"CAN_COLLIDE"];
	_this = _item41;
	_objects pushback _this;
	_objectIDs pushback 41;
	_this setPosATL [4759.7,5887.9,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
};

private _item42 = objNull;
if (_layer2) then {
	_item42 = _item10 createUnit ["O_Soldier_F",[4762.2,5885.4,0.0],[],0,"CAN_COLLIDE"];
	_this = _item42;
	_objects pushback _this;
	_objectIDs pushback 42;
	_this setPosATL [4762.2,5885.4,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
};

private _item43 = objNull;
if (_layer2) then {
	_item43 = _item10 createUnit ["O_medic_F",[4764.7,5882.9,0.0],[],0,"CAN_COLLIDE"];
	_this = _item43;
	_objects pushback _this;
	_objectIDs pushback 43;
	_this setPosATL [4764.7,5882.9,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
};

private _item44 = objNull;
if (_layer2) then {
	_item44 = _item11 createUnit ["O_Soldier_TL_F",[4762.7,5892.9,0.0],[],0,"CAN_COLLIDE"];
	_this = _item44;
	_item11 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 44;
	_this setPosATL [4762.7,5892.9,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item45 = objNull;
if (_layer2) then {
	_item45 = _item11 createUnit ["O_Soldier_LAT_F",[4765.2,5890.4,0.0],[],0,"CAN_COLLIDE"];
	_this = _item45;
	_objects pushback _this;
	_objectIDs pushback 45;
	_this setPosATL [4765.2,5890.4,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
};

private _item46 = objNull;
if (_layer2) then {
	_item46 = _item11 createUnit ["O_Soldier_F",[4767.7,5887.9,0.0],[],0,"CAN_COLLIDE"];
	_this = _item46;
	_objects pushback _this;
	_objectIDs pushback 46;
	_this setPosATL [4767.7,5887.9,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
};

private _item47 = objNull;
if (_layer2) then {
	_item47 = _item11 createUnit ["O_Soldier_F",[4770.2,5885.4,0.0],[],0,"CAN_COLLIDE"];
	_this = _item47;
	_objects pushback _this;
	_objectIDs pushback 47;
	_this setPosATL [4770.2,5885.4,0.0];
	_this setDir 300;
	_this setFormDir 300;
	_this setSkill 0.4;
};

private _triggers = [];
private _triggerIDs = [];
private _item48 = objNull;
if (_layer0) then {
	_item48 = createTrigger ["EmptyDetector",[4995,5905,0],true];
	_this = _item48;
	_triggers pushback _this;
	_triggerIDs pushback 48;
	_this setTriggerArea [400,400,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_colonel_main = _this;
	_this setVehicleVarName "RPG_quest_lurpg_quest_stratis_colonel_main";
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
	_item4 setBehaviour "AWARE";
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
if (!isNull _item10) then {
	_item10 setBehaviour "AWARE";
	_item10 setSpeedMode "FULL";
};
if (!isNull _item11) then {
	_item11 setBehaviour "AWARE";
	_item11 setSpeedMode "FULL";
};
// Crews
if (!isNull _item28 && {!isNull _item27}) then {_item28 moveInTurret [_item27,[0]]};
private _waypoints = [];
private _waypointIDs = [];
private _item49 = [];
if (_layer1) then {
	_item49 = _item5 addWaypoint [[5019.55,5959.14,0],0];
	_this = _item49;
	_waypoints pushback _this;
	_waypointIDs pushback 49;
	_this setWaypointType "MOVE";
};

private _item50 = [];
if (_layer1) then {
	_item50 = _item5 addWaypoint [[5054.05,5907.94,0],0];
	_this = _item50;
	_waypoints pushback _this;
	_waypointIDs pushback 50;
	_this setWaypointType "MOVE";
};

private _item51 = [];
if (_layer1) then {
	_item51 = _item5 addWaypoint [[4965.0,5940.0,0],0];
	_this = _item51;
	_waypoints pushback _this;
	_waypointIDs pushback 51;
	_this setWaypointType "MOVE";
};

private _item52 = [];
if (_layer1) then {
	_item52 = _item5 addWaypoint [[4960.0,5960.0,0],0];
	_this = _item52;
	_waypoints pushback _this;
	_waypointIDs pushback 52;
	_this setWaypointType "CYCLE";
};

private _item53 = [];
if (_layer1) then {
	_item53 = _item6 addWaypoint [[4995.0,5860.0,0],0];
	_this = _item53;
	_waypoints pushback _this;
	_waypointIDs pushback 53;
	_this setWaypointType "MOVE";
};

private _item54 = [];
if (_layer1) then {
	_item54 = _item6 addWaypoint [[4941.04,5883.86,0],0];
	_this = _item54;
	_waypoints pushback _this;
	_waypointIDs pushback 54;
	_this setWaypointType "MOVE";
};

private _item55 = [];
if (_layer1) then {
	_item55 = _item6 addWaypoint [[4947.82,5921.03,0],0];
	_this = _item55;
	_waypoints pushback _this;
	_waypointIDs pushback 55;
	_this setWaypointType "MOVE";
};

private _item56 = [];
if (_layer1) then {
	_item56 = _item6 addWaypoint [[4961.56,5883.86,0],0];
	_this = _item56;
	_waypoints pushback _this;
	_waypointIDs pushback 56;
	_this setWaypointType "CYCLE";
};

private _item57 = [];
if (_layer2) then {
	_item57 = _item10 addWaypoint [[5027.5,5870.67,0],0];
	_this = _item57;
	_waypoints pushback _this;
	_waypointIDs pushback 57;
	_this setWaypointType "MOVE";
};

private _item58 = [];
if (_layer2) then {
	_item58 = _item10 addWaypoint [[5005.0,5900.0,0],0];
	_this = _item58;
	_waypoints pushback _this;
	_waypointIDs pushback 58;
	_this setWaypointType "MOVE";
};

private _item59 = [];
if (_layer2) then {
	_item59 = _item11 addWaypoint [[5027.5,5870.67,0],0];
	_this = _item59;
	_waypoints pushback _this;
	_waypointIDs pushback 59;
	_this setWaypointType "MOVE";
};

private _item60 = [];
if (_layer2) then {
	_item60 = _item11 addWaypoint [[5005.0,5900.0,0],0];
	_this = _item60;
	_waypoints pushback _this;
	_waypointIDs pushback 60;
	_this setWaypointType "MOVE";
};

private _logics = [];
private _logicIDs = [];
isNil {
	if !(isNull _item27) then {
		this = _item27;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull _item38) then {
		this = _item38;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull (leader _item1)) then {
		this = (leader _item1);
		this setVariable ["RPG_noHunt", true];
	};
	if !(isNull (leader _item7)) then {
		this = (leader _item7);
		this setVariable ["RPG_noHunt", true];
	};
	if !(isNull (leader _item8)) then {
		this = (leader _item8);
		this setVariable ["RPG_noHunt", true];
	};
	if !(isNull (leader _item10)) then {
		this = (leader _item10);
		this setVariable ["RPG_noDynamicSimulation", true];
	};
	if !(isNull (leader _item11)) then {
		this = (leader _item11);
		this setVariable ["RPG_noDynamicSimulation", true];
	};
};
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
