// Export of 'RPG_quest_lurpg_quest_stratis_paymaster.Stratis'
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer0 = (_allWhitelisted || {"convoy" in _layerWhiteList}) && {!("convoy" in _layerBlackList)};
private _markers = [];
private _markerIDs = [];
private _item1 = "";
if (_layer0) then {
	_item1 = createMarker ["lurpg_quest_stratis_paymaster_sighting",[3066.7,3798.6,0]];
	_this = _item1;
	_markers pushback _this;
	_markerIDs pushback 1;
	_this setMarkerShape "ICON";
	_this setMarkerType "Empty";
};

private _groups = [];
private _groupIDs = [];
private _item2 = grpNull;
if (_layer0) then {
	_item2 = createGroup east;
	_this = _item2;
	_groups pushback _this;
	_groupIDs pushback 2;
};

private _objects = [];
private _objectIDs = [];
private _units = [];
private _agents = [];
private _item3 = objNull;
if (_layer0) then {
	_item3 = createVehicle ["O_G_Offroad_01_armed_F",[3066.7,3798.6,0],[],0,"CAN_COLLIDE"];
	_this = _item3;
	_objects pushback _this;
	_objectIDs pushback 3;
	_this setDir 92;
	_this setPosATL [3066.7,3798.6,0.2];
	lurpg_quest_stratis_paymaster_lead = _this;
	_this setVehicleVarName "lurpg_quest_stratis_paymaster_lead";
};

private _item4 = objNull;
if (_layer0) then {
	_item4 = createVehicle ["O_Truck_02_covered_F",[3046.7,3799.0,0],[],0,"CAN_COLLIDE"];
	_this = _item4;
	_objects pushback _this;
	_objectIDs pushback 4;
	_this setDir 91;
	_this setPosATL [3046.7,3799.0,0.2];
	lurpg_quest_stratis_paymaster_paytruck = _this;
	_this setVehicleVarName "lurpg_quest_stratis_paymaster_paytruck";
};

private _item5 = objNull;
if (_layer0) then {
	_item5 = createVehicle ["O_G_Offroad_01_armed_F",[3026.7,3799.1,0],[],0,"CAN_COLLIDE"];
	_this = _item5;
	_objects pushback _this;
	_objectIDs pushback 5;
	_this setDir 90;
	_this setPosATL [3026.7,3799.1,0.2];
	lurpg_quest_stratis_paymaster_rear = _this;
	_this setVehicleVarName "lurpg_quest_stratis_paymaster_rear";
};

private _item6 = objNull;
if (_layer0) then {
	_item6 = _item2 createUnit ["O_Soldier_F",[3069.7,3798.6,0.0],[],0,"CAN_COLLIDE"];
	_this = _item6;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 6;
	_this setPosATL [3069.7,3798.6,0.0];
	_this setDir 92;
	_this setFormDir 92;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item7 = objNull;
if (_layer0) then {
	_item7 = _item2 createUnit ["O_Soldier_F",[3070.7,3798.6,0.0],[],0,"CAN_COLLIDE"];
	_this = _item7;
	_objects pushback _this;
	_objectIDs pushback 7;
	_this setPosATL [3070.7,3798.6,0.0];
	_this setDir 92;
	_this setFormDir 92;
	_this setSkill 0.4;
};

private _item8 = objNull;
if (_layer0) then {
	_item8 = _item2 createUnit ["O_Soldier_F",[3049.7,3799.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setPosATL [3049.7,3799.0,0.0];
	_this setDir 91;
	_this setFormDir 91;
	_this setSkill 0.4;
};

private _item9 = objNull;
if (_layer0) then {
	_item9 = _item2 createUnit ["O_Soldier_F",[3029.7,3799.1,0.0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setPosATL [3029.7,3799.1,0.0];
	_this setDir 90;
	_this setFormDir 90;
	_this setSkill 0.4;
};

private _item10 = objNull;
if (_layer0) then {
	_item10 = _item2 createUnit ["O_Soldier_F",[3030.7,3799.1,0.0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setPosATL [3030.7,3799.1,0.0];
	_this setDir 90;
	_this setFormDir 90;
	_this setSkill 0.4;
};

private _triggers = [];
private _triggerIDs = [];
// Group attributes
if (!isNull _item2) then {
	_item2 setBehaviour "SAFE";
	_item2 setSpeedMode "LIMITED";
	_item2 setFormation "COLUMN";
	_item2 setCombatMode "YELLOW";
};
// Crews
if (!isNull _item6 && {!isNull _item3}) then {_item6 moveInDriver _item3};
if (!isNull _item7 && {!isNull _item3}) then {_item7 moveInTurret [_item3,[0]]};
if (!isNull _item8 && {!isNull _item4}) then {_item8 moveInDriver _item4};
if (!isNull _item9 && {!isNull _item5}) then {_item9 moveInDriver _item5};
if (!isNull _item10 && {!isNull _item5}) then {_item10 moveInTurret [_item5,[0]]};
private _waypoints = [];
private _waypointIDs = [];
private _item11 = [];
if (_layer0) then {
	_item11 = _item2 addWaypoint [[3420.3,3838.0,0],0];
	_this = _item11;
	_waypoints pushback _this;
	_waypointIDs pushback 11;
	_this setWaypointType "MOVE";
};

private _item12 = [];
if (_layer0) then {
	_item12 = _item2 addWaypoint [[3763.5,3762.1,0],0];
	_this = _item12;
	_waypoints pushback _this;
	_waypointIDs pushback 12;
	_this setWaypointType "MOVE";
};

private _item13 = [];
if (_layer0) then {
	_item13 = _item2 addWaypoint [[4132.7,3553.7,0],0];
	_this = _item13;
	_waypoints pushback _this;
	_waypointIDs pushback 13;
	_this setWaypointType "MOVE";
};

private _item14 = [];
if (_layer0) then {
	_item14 = _item2 addWaypoint [[3883.0,3384.3,0],0];
	_this = _item14;
	_waypoints pushback _this;
	_waypointIDs pushback 14;
	_this setWaypointType "MOVE";
};

private _item15 = [];
if (_layer0) then {
	_item15 = _item2 addWaypoint [[3903.5,3404.4,0],0];
	_this = _item15;
	_waypoints pushback _this;
	_waypointIDs pushback 15;
	_this setWaypointType "MOVE";
};

private _item16 = [];
if (_layer0) then {
	_item16 = _item2 addWaypoint [[4113.8,3560.2,0],0];
	_this = _item16;
	_waypoints pushback _this;
	_waypointIDs pushback 16;
	_this setWaypointType "MOVE";
};

private _item17 = [];
if (_layer0) then {
	_item17 = _item2 addWaypoint [[3744.3,3765.1,0],0];
	_this = _item17;
	_waypoints pushback _this;
	_waypointIDs pushback 17;
	_this setWaypointType "MOVE";
};

private _item18 = [];
if (_layer0) then {
	_item18 = _item2 addWaypoint [[3404.5,3846.1,0],0];
	_this = _item18;
	_waypoints pushback _this;
	_waypointIDs pushback 18;
	_this setWaypointType "MOVE";
};

private _item19 = [];
if (_layer0) then {
	_item19 = _item2 addWaypoint [[2970.2,3802.9,0],0];
	_this = _item19;
	_waypoints pushback _this;
	_waypointIDs pushback 19;
	_this setWaypointType "MOVE";
};

private _item20 = [];
if (_layer0) then {
	_item20 = _item2 addWaypoint [[2834.0,3830.0,0],0];
	_this = _item20;
	_waypoints pushback _this;
	_waypointIDs pushback 20;
	_this setWaypointType "MOVE";
};

private _item21 = [];
if (_layer0) then {
	_item21 = _item2 addWaypoint [[3066.7,3798.6,0],0];
	_this = _item21;
	_waypoints pushback _this;
	_waypointIDs pushback 21;
	_this setWaypointType "CYCLE";
};

private _logics = [];
private _logicIDs = [];
isNil {
	if !(isNull _item3) then {
		this = _item3;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this; this forceFollowRoad true; this setConvoySeparation 30;
	};
	if !(isNull _item4) then {
		this = _item4;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this; this forceFollowRoad true; this setConvoySeparation 30;
	};
	if !(isNull _item5) then {
		this = _item5;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this; this forceFollowRoad true; this setConvoySeparation 30;
	};
	if !(isNull (leader _item2)) then {
		this = (leader _item2);
		this setVariable ["RPG_noDynamicSimulation", true]; this setVariable ["RPG_noHunt", true];
	};
};
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
