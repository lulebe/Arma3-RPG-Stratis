// Export of 'RPG_quest_lurpg_quest_stratis_radiotower.Stratis' by lele on v0.9

///////////////////////////////////////////////////////////////////////////////////////////
// Init
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layerRoot = (_allWhitelisted || {true in _layerWhiteList}) && {!(true in _layerBlackList)};
private _layer2 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};


///////////////////////////////////////////////////////////////////////////////////////////
// Markers
private _markers = [];
private _markerIDs = [];

private _item50 = "";
if (_layer2) then {
	_item50 = createMarker ["lurpg_quest_stratis_radiotower_supplies",[2844.37,3697.11,0]];
	_this = _item50;
	_markers pushback _this;
	_markerIDs pushback 50;
	_this setMarkerType "Empty";
	if (0 != 0 && isServer) then {[_this, 0] remoteExec ['setMarkerDrawPriority', 0, true]};
	_this setMarkerShape "ICON";
	if ("NONE" != 'NONE' && isServer) then {_this setMarkerShape "NONE"};
};


///////////////////////////////////////////////////////////////////////////////////////////
// Groups
private _groups = [];
private _groupIDs = [];

private _item46 = grpNull;
if (_layer2) then {
	_item46 = createGroup civilian;
	_this = _item46;
	_groups pushback _this;
	_groupIDs pushback 46;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Objects, units, agents
private _objects = [];
private _objectIDs = [];
private _units = [];
private _agents = [];

private _item47 = objNull;
if (_layer2) then {
	_item47 = createAgent ['C_man_polo_5_F', [2036.42,4161.58,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _item47;
	_this = _item47;
	_objects pushback _this;
	_objectIDs pushback 47;
	_this setPosWorld [2036.42,4161.63,2.73487];
	_this setVectorDirAndUp [[0.992104,-0.12542,0],[0,0,1]];
	lurpg_quest_stratis_radiotower_operator = _this;
	_this setVehicleVarName "lurpg_quest_stratis_radiotower_operator";
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Giorgos Karmanlis";;
	_this setface "GreekHead_A3_03";;
	_this setspeaker "Male06GRE";;
	_this setpitch 1.01;;
	if (0.5 != 0.5) then {[_this, ['aimingShake', 0.5]] remoteExec ['setSkill', _this]};
	if (0.5 != 0.5) then {[_this, ['aimingSpeed', 0.5]] remoteExec ['setSkill', _this]};
	if (0.5 != 0.5) then {[_this, ['aimingAccuracy', 0.5]] remoteExec ['setSkill', _this]};
	if (0.5 != 0.5) then {[_this, ['commanding', 0.5]] remoteExec ['setSkill', _this]};
	if (0.5 != 0.5) then {[_this, ['courage', 0.5]] remoteExec ['setSkill', _this]};
	if (0.5 != 0.5) then {[_this, ['general', 0.5]] remoteExec ['setSkill', _this]};
	if (0.5 != 0.5) then {[_this, ['reloadSpeed', 0.5]] remoteExec ['setSkill', _this]};
	if (0.5 != 0.5) then {[_this, ['spotDistance', 0.5]] remoteExec ['setSkill', _this]};
	if (0.5 != 0.5) then {[_this, ['spotTime', 0.5]] remoteExec ['setSkill', _this]};
	if (0.5 != 0.5) then {[_this, 0.5] remoteExec ['allowFleeing', _this]};
	if (!isClass (configFile >> 'CfgPatches' >> 'ace_common') || isClass (configFile >> 'CfgPatches' >> 'ace_nomedical')) then {[_this, ['Medic', false]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['Engineer', false]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['ExplosiveSpecialist', false]] remoteExec ['setUnitTrait', _this]};
	[_this, ['UAVHacker', false]] remoteExec ['setUnitTrait', _this];
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['CamouflageCoef', 1]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['AudibleCoef', 1]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['LoadCoef', 1]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['StaminaDrainCoef', 1]] remoteExec ['setUnitTrait', _this]};
	;
};


private _item44 = objNull;
if (_layer2) then {
	_item44 = createVehicle ["Land_i_House_Small_02_V3_F",[2004.18,4155.22,0],[],0,"CAN_COLLIDE"];
	_this = _item44;
	_objects pushback _this;
	_objectIDs pushback 44;
	_this setPosWorld [2004.18,4155.22,4.15096];
	_this setVectorDirAndUp [[0.975806,-0.218637,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
};


private _item45 = objNull;
if (_layer2) then {
	_item45 = createVehicle ["Land_TBox_F",[2038.56,4161.72,0],[],0,"CAN_COLLIDE"];
	_this = _item45;
	_objects pushback _this;
	_objectIDs pushback 45;
	_this setPosWorld [2038.56,4161.72,4.38904];
	_this setVectorDirAndUp [[0.991296,-0.131651,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	;
};


private _item41 = objNull;
if (_layer2) then {
	_item41 = createVehicle ["Land_TTowerBig_1_F",[2124.6,4277.04,0],[],0,"CAN_COLLIDE"];
	_this = _item41;
	_objects pushback _this;
	_objectIDs pushback 41;
	_this setPosWorld [2124.6,4277.04,74.1303];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	lurpg_quest_stratis_radiotower_tower = _this;
	_this setVehicleVarName "lurpg_quest_stratis_radiotower_tower";
	_this setDamage [1,false];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	;
};


private _item48 = objNull;
if (_layer2) then {
	_item48 = createVehicle ["Land_IronPipes_F",[2844.25,3698.86,8.39233e-05],[],0,"CAN_COLLIDE"];
	_this = _item48;
	_objects pushback _this;
	_objectIDs pushback 48;
	_this setPosWorld [2844.25,3698.86,45.5265];
	_this setVectorDirAndUp [[0,0.999298,-0.037472],[0.00749277,0.0374709,0.99927]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	;
};


private _item49 = objNull;
if (_layer2) then {
	_item49 = createVehicle ["Land_WoodenPlanks_01_pine_F",[2844.02,3695.48,0.00283051],[],0,"CAN_COLLIDE"];
	_this = _item49;
	_objects pushback _this;
	_objectIDs pushback 49;
	_this setPosWorld [2844.02,3695.48,45.7659];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	;
};



///////////////////////////////////////////////////////////////////////////////////////////
// Triggers
private _triggers = [];
private _triggerIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Group attributes (applied only once group units exist)
_this = _item46;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	                            if (isNil 'CBA_fnc_setCallsign') then {                                _this setGroupId ["Alpha 1-1"];                            } else {                                [_this, "Alpha 1-1"] call CBA_fnc_setCallsign;                            };;
	_this enableDynamicSimulation true;
	if (!is3DEN && 0 > 0) then {[_this, getPosATL (leader _this), 0] call BIS_fnc_taskPatrol};
	;
	            if (!is3DEN && isServer && (["","Default","Alpha 1-1",true,true]#0 != '')) then            {                ["","Default","Alpha 1-1",true,true] params                [                    ['_type', ''],                    ['_color', 'Default'],                    ['_markerText', groupID _this],                    ['_showGroupSize', true],                    ['_showVehicle', true]                ];                private _marker = createMarkerLocal                [                    format ['ENH_Group_Marker_["","Default","Alpha 1-1",true,true]', hashValue systemTime],                    [0, 0]                ];                _markerText = _markerText call BIS_fnc_localize;                _marker setMarkerTypeLocal _type;                _marker setMarkerColorLocal _color;                if (isNil 'ENH_GroupMarker_Initialized') then                {                    ENH_GroupMarker_Initialized = true;                    ENH_GroupMarker_Markers = createHashMap;                    ENH_GroupMarker_LastFrame = 0;                    ENH_GroupMarker_FrameInterval = 5;                    addMissionEventHandler                    [                        'EachFrame',                        {                            if (ENH_GroupMarker_LastFrame + ENH_GroupMarker_FrameInterval <= diag_frameNo) then                            {                                ENH_GroupMarker_LastFrame = diag_frameNo;                                ENH_GroupMarker_Markers apply                                {                                    values _y params keys _y;                                    if (_group getVariable ['ENH_GroupMarker_Update', false]) then {continue};                                    if (markerShape _x == '' || {isNull _group}) then                                    {                                        ENH_GroupMarker_Markers deleteAt _x;                                    }                                    else                                    {                                        private _leader = leader _group;                                        private _textExt = '';                                        if (_showVehicle && {!isNull objectParent _leader}) then                                        {                                            _textExt = format ['[["","Default","Alpha 1-1",true,true]]', getText (configOf objectParent _leader >> 'displayName')];                                        };                                        if (_showGroupSize) then                                        {                                            _textExt = format ['["","Default","Alpha 1-1",true,true] []',_textExt, count units _group];                                        };                                        _x setMarkerTextLocal format ['["","Default","Alpha 1-1",true,true] ', _markerText, _textExt];                                        _x setMarkerPos _leader;                                    };                                };                            };                        }                    ];                };                ENH_GroupMarker_Markers set                [                    _marker,                    createHashMapFromArray                    [
                        ['_group', _this],                        ['_markerText', _markerText],                        ['_showGroupSize', _showGroupSize],                        ['_showVehicle', _showVehicle]                    ]                ];            };
	;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Waypoints
private _waypoints = [];
private _waypointIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Logics
private _logics = [];
private _logicIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Layers
if (_layer2) then {missionNamespace setVariable ["RPG_quest_lurpg_quest_stratis_radiotower_main",[[_item47,_item44,_item45,_item41,_item48,_item49],[_item50]]];};


///////////////////////////////////////////////////////////////////////////////////////////
// Crews


///////////////////////////////////////////////////////////////////////////////////////////
// Vehicle cargo


///////////////////////////////////////////////////////////////////////////////////////////
// Connections


///////////////////////////////////////////////////////////////////////////////////////////
// Inits (executed only once all entities exist; isNil used to ensure non-scheduled environment)
isNil {
	if !(isnull _item44) then {
		this = _item44;
		this setVariable ["RPG_keepAfterQuest", true];;
	};
	if !(isnull _item45) then {
		this = _item45;
		this setVariable ["RPG_keepAfterQuest", true];;
	};
	if !(isnull _item41) then {
		this = _item41;
		this setVariable ["RPG_keepAfterQuest", true];;
	};
};


///////////////////////////////////////////////////////////////////////////////////////////
// Module activations (only once everything is spawned and connected)


///////////////////////////////////////////////////////////////////////////////////////////
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs],[_units,_agents]]
