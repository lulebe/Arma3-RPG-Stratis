// Export of 'RPG_quest_lurpg_quest_stratis_cephas.Stratis'
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layer0 = (_allWhitelisted || {"elder" in _layerWhiteList}) && {!("elder" in _layerBlackList)};
private _layer1 = (_allWhitelisted || {"bootstrap" in _layerWhiteList}) && {!("bootstrap" in _layerBlackList)};
private _layer2 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};
private _layer3 = (_allWhitelisted || {"qrf" in _layerWhiteList}) && {!("qrf" in _layerBlackList)};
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
if (_layer3) then {
	_item6 = createGroup east;
	_this = _item6;
	_groups pushback _this;
	_groupIDs pushback 6;
};

private _item7 = grpNull;
if (_layer3) then {
	_item7 = createGroup east;
	_this = _item7;
	_groups pushback _this;
	_groupIDs pushback 7;
};

private _item8 = grpNull;
if (_layer3) then {
	_item8 = createGroup east;
	_this = _item8;
	_groups pushback _this;
	_groupIDs pushback 8;
};

private _objects = [];
private _objectIDs = [];
private _units = [];
private _agents = [];
private _item9 = objNull;
if (_layer0) then {
	_item9 = createAgent ["C_man_1_1_F",[3064.0,2112.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_agents pushBack _this;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setPosATL [3064.0,2112.0,0.0];
	_this setDir 210;
	lurpg_quest_stratis_cephas_elder = _this;
	_this setVehicleVarName "lurpg_quest_stratis_cephas_elder";
	_this allowDamage false;
	_this disableAI "MOVE";
	_this setName "Spiros";
};

private _item10 = objNull;
if (_layer2) then {
	_item10 = createVehicle ["Land_BagFence_Long_F",[2787.0,1767.73,0.0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setDir 40;
	_this setPosATL [2787.0,1767.73,0.0];
};

private _item11 = objNull;
if (_layer2) then {
	_item11 = createVehicle ["Land_BagFence_Long_F",[2793.0,1763.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setDir 40;
	_this setPosATL [2793.0,1763.0,0.0];
};

private _item12 = objNull;
if (_layer2) then {
	_item12 = createVehicle ["Land_Campfire_F",[2785.0,1743.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setDir 0;
	_this setPosATL [2785.0,1743.0,0.0];
};

private _item13 = objNull;
if (_layer2) then {
	_item13 = createVehicle ["Land_TentA_F",[2783.5,1732.87,0.0],[],0,"CAN_COLLIDE"];
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setDir 130;
	_this setPosATL [2783.5,1732.87,0.0];
};

private _item14 = objNull;
if (_layer2) then {
	_item14 = _item1 createUnit ["O_Soldier_SL_F",[2778.0,1749.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_item1 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setPosATL [2778.0,1749.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item15 = objNull;
if (_layer2) then {
	_item15 = _item1 createUnit ["O_Soldier_F",[2783.0,1741.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item15;
	_objects pushback _this;
	_objectIDs pushback 15;
	_this setPosATL [2783.0,1741.0,0.0];
	_this setDir 129;
	_this setFormDir 129;
	_this setSkill 0.4;
};

private _item16 = objNull;
if (_layer2) then {
	_item16 = _item1 createUnit ["O_medic_F",[2782.0,1739.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setPosATL [2782.0,1739.0,0.0];
	_this setDir 198;
	_this setFormDir 198;
	_this setSkill 0.4;
};

private _item17 = objNull;
if (_layer2) then {
	_item17 = _item2 createUnit ["O_soldier_M_F",[2766.4,1760.54,3.56],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_item2 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setPosATL [2766.4,1760.54,3.56];
	_this setDir 45;
	_this setFormDir 45;
	_this setSkill 0.4;
	_this setUnitPos "UP";
};

private _item18 = objNull;
if (_layer2) then {
	_item18 = _item2 createUnit ["O_Soldier_F",[2769.95,1729.95,0.48],[],0,"CAN_COLLIDE"];
	_this = _item18;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setPosATL [2769.95,1729.95,0.48];
	_this setDir 150;
	_this setFormDir 150;
	_this setSkill 0.4;
	_this setUnitPos "UP";
};

private _item19 = objNull;
if (_layer2) then {
	_item19 = _item3 createUnit ["O_Soldier_AR_F",[2800.0,1762.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_item3 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setPosATL [2800.0,1762.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item20 = objNull;
if (_layer2) then {
	_item20 = _item3 createUnit ["O_Soldier_GL_F",[2804.0,1757.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item20;
	_objects pushback _this;
	_objectIDs pushback 20;
	_this setPosATL [2804.0,1757.0,0.0];
	_this setDir 141;
	_this setFormDir 141;
	_this setSkill 0.4;
};

private _item21 = objNull;
if (_layer2) then {
	_item21 = _item4 createUnit ["O_Soldier_TL_F",[2749.0,1773.27,0.0],[],0,"CAN_COLLIDE"];
	_this = _item21;
	_item4 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 21;
	_this setPosATL [2749.0,1773.27,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item22 = objNull;
if (_layer2) then {
	_item22 = _item4 createUnit ["O_Soldier_AR_F",[2751.27,1774.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item22;
	_objects pushback _this;
	_objectIDs pushback 22;
	_this setPosATL [2751.27,1774.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item23 = objNull;
if (_layer2) then {
	_item23 = _item4 createUnit ["O_Soldier_GL_F",[2754.27,1774.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item23;
	_objects pushback _this;
	_objectIDs pushback 23;
	_this setPosATL [2754.27,1774.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item24 = objNull;
if (_layer2) then {
	_item24 = _item4 createUnit ["O_Soldier_F",[2751.0,1772.0,0.0],[],0,"CAN_COLLIDE"];
	_this = _item24;
	_objects pushback _this;
	_objectIDs pushback 24;
	_this setPosATL [2751.0,1772.0,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item25 = objNull;
if (_layer2) then {
	_item25 = _item5 createUnit ["O_Soldier_TL_F",[2760.52,1702.95,0.0],[],0,"CAN_COLLIDE"];
	_this = _item25;
	_item5 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 25;
	_this setPosATL [2760.52,1702.95,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
	_this setRank "CORPORAL";
};

private _item26 = objNull;
if (_layer2) then {
	_item26 = _item5 createUnit ["O_Soldier_F",[2763.52,1702.95,0.0],[],0,"CAN_COLLIDE"];
	_this = _item26;
	_objects pushback _this;
	_objectIDs pushback 26;
	_this setPosATL [2763.52,1702.95,0.0];
	_this setDir 0;
	_this setFormDir 0;
	_this setSkill 0.4;
};

private _item27 = objNull;
if (_layer3) then {
	_item27 = _item6 createUnit ["O_Soldier_SL_F",[2987.8,1976.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item27;
	_item6 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 27;
	_this setPosATL [2987.8,1976.2,0.0];
	_this setDir 220;
	_this setFormDir 220;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item28 = objNull;
if (_layer3) then {
	_item28 = _item6 createUnit ["O_Soldier_AR_F",[2990.3,1978.7,0.0],[],0,"CAN_COLLIDE"];
	_this = _item28;
	_objects pushback _this;
	_objectIDs pushback 28;
	_this setPosATL [2990.3,1978.7,0.0];
	_this setDir 220;
	_this setFormDir 220;
	_this setSkill 0.4;
};

private _item29 = objNull;
if (_layer3) then {
	_item29 = _item6 createUnit ["O_Soldier_GL_F",[2992.8,1981.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item29;
	_objects pushback _this;
	_objectIDs pushback 29;
	_this setPosATL [2992.8,1981.2,0.0];
	_this setDir 220;
	_this setFormDir 220;
	_this setSkill 0.4;
};

private _item30 = objNull;
if (_layer3) then {
	_item30 = _item6 createUnit ["O_Soldier_F",[2995.3,1983.7,0.0],[],0,"CAN_COLLIDE"];
	_this = _item30;
	_objects pushback _this;
	_objectIDs pushback 30;
	_this setPosATL [2995.3,1983.7,0.0];
	_this setDir 220;
	_this setFormDir 220;
	_this setSkill 0.4;
};

private _item31 = objNull;
if (_layer3) then {
	_item31 = _item6 createUnit ["O_medic_F",[2997.8,1986.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item31;
	_objects pushback _this;
	_objectIDs pushback 31;
	_this setPosATL [2997.8,1986.2,0.0];
	_this setDir 220;
	_this setFormDir 220;
	_this setSkill 0.4;
};

private _item32 = objNull;
if (_layer3) then {
	_item32 = _item7 createUnit ["O_Soldier_TL_F",[2995.8,1976.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item32;
	_item7 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 32;
	_this setPosATL [2995.8,1976.2,0.0];
	_this setDir 220;
	_this setFormDir 220;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item33 = objNull;
if (_layer3) then {
	_item33 = _item7 createUnit ["O_Soldier_LAT_F",[2998.3,1978.7,0.0],[],0,"CAN_COLLIDE"];
	_this = _item33;
	_objects pushback _this;
	_objectIDs pushback 33;
	_this setPosATL [2998.3,1978.7,0.0];
	_this setDir 220;
	_this setFormDir 220;
	_this setSkill 0.4;
};

private _item34 = objNull;
if (_layer3) then {
	_item34 = _item7 createUnit ["O_Soldier_AR_F",[3000.8,1981.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item34;
	_objects pushback _this;
	_objectIDs pushback 34;
	_this setPosATL [3000.8,1981.2,0.0];
	_this setDir 220;
	_this setFormDir 220;
	_this setSkill 0.4;
};

private _item35 = objNull;
if (_layer3) then {
	_item35 = _item7 createUnit ["O_Soldier_F",[3003.3,1983.7,0.0],[],0,"CAN_COLLIDE"];
	_this = _item35;
	_objects pushback _this;
	_objectIDs pushback 35;
	_this setPosATL [3003.3,1983.7,0.0];
	_this setDir 220;
	_this setFormDir 220;
	_this setSkill 0.4;
};

private _item36 = objNull;
if (_layer3) then {
	_item36 = createVehicle ["O_G_Offroad_01_armed_F",[3015.7,1965.2,0],[],0,"CAN_COLLIDE"];
	_this = _item36;
	_objects pushback _this;
	_objectIDs pushback 36;
	_this setDir 340;
	_this setPosATL [3015.7,1965.2,0.2];
};

private _item37 = objNull;
if (_layer3) then {
	_item37 = _item8 createUnit ["O_Soldier_F",[3018.7,1965.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item37;
	_item8 selectLeader _this;
	_objects pushback _this;
	_objectIDs pushback 37;
	_this setPosATL [3018.7,1965.2,0.0];
	_this setDir 340;
	_this setFormDir 340;
	_this setSkill 0.4;
	_this setRank "SERGEANT";
};

private _item38 = objNull;
if (_layer3) then {
	_item38 = _item8 createUnit ["O_Soldier_F",[3019.7,1965.2,0.0],[],0,"CAN_COLLIDE"];
	_this = _item38;
	_objects pushback _this;
	_objectIDs pushback 38;
	_this setPosATL [3019.7,1965.2,0.0];
	_this setDir 340;
	_this setFormDir 340;
	_this setSkill 0.4;
};

private _triggers = [];
private _triggerIDs = [];
private _item39 = objNull;
if (_layer1) then {
	_item39 = createTrigger ["EmptyDetector",[2772,1745,0],true];
	_this = _item39;
	_triggers pushback _this;
	_triggerIDs pushback 39;
	_this setTriggerArea [380,380,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_cephas_main = _this;
	_this setVehicleVarName "RPG_quest_lurpg_quest_stratis_cephas_main";
};

// Group attributes
if (!isNull _item1) then {
	_item1 setBehaviour "SAFE";
	_item1 setSpeedMode "LIMITED";
	_item1 enableDynamicSimulation true;
};
if (!isNull _item2) then {
	_item2 setBehaviour "AWARE";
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
	_item6 setSpeedMode "FULL";
};
if (!isNull _item7) then {
	_item7 setBehaviour "AWARE";
	_item7 setSpeedMode "FULL";
};
if (!isNull _item8) then {
	_item8 setBehaviour "AWARE";
	_item8 setSpeedMode "NORMAL";
};
// Crews
if (!isNull _item37 && {!isNull _item36}) then {_item37 moveInDriver _item36};
if (!isNull _item38 && {!isNull _item36}) then {_item38 moveInTurret [_item36,[0]]};
private _waypoints = [];
private _waypointIDs = [];
private _item40 = [];
if (_layer2) then {
	_item40 = _item4 addWaypoint [[2797.3,1788.07,0],0];
	_this = _item40;
	_waypoints pushback _this;
	_waypointIDs pushback 40;
	_this setWaypointType "MOVE";
};

private _item41 = [];
if (_layer2) then {
	_item41 = _item4 addWaypoint [[2815.0,1730.0,0],0];
	_this = _item41;
	_waypoints pushback _this;
	_waypointIDs pushback 41;
	_this setWaypointType "MOVE";
};

private _item42 = [];
if (_layer2) then {
	_item42 = _item4 addWaypoint [[2746.56,1716.82,0],0];
	_this = _item42;
	_waypoints pushback _this;
	_waypointIDs pushback 42;
	_this setWaypointType "MOVE";
};

private _item43 = [];
if (_layer2) then {
	_item43 = _item4 addWaypoint [[2750.0,1773.0,0],0];
	_this = _item43;
	_waypoints pushback _this;
	_waypointIDs pushback 43;
	_this setWaypointType "CYCLE";
};

private _item44 = [];
if (_layer2) then {
	_item44 = _item5 addWaypoint [[2730.0,1730.0,0],0];
	_this = _item44;
	_waypoints pushback _this;
	_waypointIDs pushback 44;
	_this setWaypointType "MOVE";
};

private _item45 = [];
if (_layer2) then {
	_item45 = _item5 addWaypoint [[2740.0,1770.0,0],0];
	_this = _item45;
	_waypoints pushback _this;
	_waypointIDs pushback 45;
	_this setWaypointType "MOVE";
};

private _item46 = [];
if (_layer2) then {
	_item46 = _item5 addWaypoint [[2791.0,1711.73,0],0];
	_this = _item46;
	_waypoints pushback _this;
	_waypointIDs pushback 46;
	_this setWaypointType "MOVE";
};

private _item47 = [];
if (_layer2) then {
	_item47 = _item5 addWaypoint [[2757.5,1695.67,0],0];
	_this = _item47;
	_waypoints pushback _this;
	_waypointIDs pushback 47;
	_this setWaypointType "CYCLE";
};

private _item48 = [];
if (_layer3) then {
	_item48 = _item6 addWaypoint [[2794.09,1776.04,0],0];
	_this = _item48;
	_waypoints pushback _this;
	_waypointIDs pushback 48;
	_this setWaypointType "MOVE";
};

private _item49 = [];
if (_layer3) then {
	_item49 = _item6 addWaypoint [[2781.35,1748.72,0],0];
	_this = _item49;
	_waypoints pushback _this;
	_waypointIDs pushback 49;
	_this setWaypointType "MOVE";
};

private _item50 = [];
if (_layer3) then {
	_item50 = _item7 addWaypoint [[2794.09,1776.04,0],0];
	_this = _item50;
	_waypoints pushback _this;
	_waypointIDs pushback 50;
	_this setWaypointType "MOVE";
};

private _item51 = [];
if (_layer3) then {
	_item51 = _item7 addWaypoint [[2781.35,1748.72,0],0];
	_this = _item51;
	_waypoints pushback _this;
	_waypointIDs pushback 51;
	_this setWaypointType "MOVE";
};

private _item52 = [];
if (_layer3) then {
	_item52 = _item8 addWaypoint [[2800,1766,0],0];
	_this = _item52;
	_waypoints pushback _this;
	_waypointIDs pushback 52;
	_this setWaypointType "MOVE";
};

private _logics = [];
private _logicIDs = [];
isNil {
	if !(isNull _item9) then {
		this = _item9;
		this setVariable ["RPG_dialogueName", "Spiros", true]; this setVariable ["RPG_keepAfterQuest", true];
	};
	if !(isNull _item36) then {
		this = _item36;
		clearWeaponCargoGlobal this; clearMagazineCargoGlobal this; clearItemCargoGlobal this; clearBackpackCargoGlobal this;
	};
	if !(isNull (leader _item6)) then {
		this = (leader _item6);
		this setVariable ["RPG_noDynamicSimulation", true];
	};
	if !(isNull (leader _item7)) then {
		this = (leader _item7);
		this setVariable ["RPG_noDynamicSimulation", true];
	};
	if !(isNull (leader _item8)) then {
		this = (leader _item8);
		this setVariable ["RPG_noDynamicSimulation", true];
	};
};
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
