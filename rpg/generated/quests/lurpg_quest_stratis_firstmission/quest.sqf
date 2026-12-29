// Export of 'RPG_quest_lurpg_quest_stratis_firstmission.Stratis' by lele on v0.9

///////////////////////////////////////////////////////////////////////////////////////////
// Init
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layerRoot = (_allWhitelisted || {true in _layerWhiteList}) && {!(true in _layerBlackList)};
private _layer2 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};
private _layer0 = (_allWhitelisted || {"bootstrap" in _layerWhiteList}) && {!("bootstrap" in _layerBlackList)};


///////////////////////////////////////////////////////////////////////////////////////////
// Markers
private _markers = [];
private _markerIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Groups
private _groups = [];
private _groupIDs = [];

private _item12 = grpNull;
if (_layer2) then {
	_item12 = createGroup east;
	_this = _item12;
	_groups pushback _this;
	_groupIDs pushback 12;
};

private _item15 = grpNull;
if (_layer2) then {
	_item15 = createGroup east;
	_this = _item15;
	_groups pushback _this;
	_groupIDs pushback 15;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Objects
private _objects = [];
private _objectIDs = [];

private _item13 = objNull;
if (_layer2) then {
	_item13 = _item12 createUnit ["O_Soldier_GL_F",[2002.67,2361.81,0],[],0,"CAN_COLLIDE"];
	_item12 selectLeader _item13;
	_this = _item13;
	_objects pushback _this;
	_objectIDs pushback 13;
	_this setPosWorld [2002.67,2361.86,23.6579];
	_this setVectorDirAndUp [[-0.94444,0.328685,0],[0,0,1]];
	_this setSkill 0.45;
	_this setRank "CORPORAL";
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Luqman Mohammadi";;
	_this setface "PersianHead_A3_02";;
	_this setspeaker "Male02PER";;
	_this setpitch 1.03;;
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

private _item14 = objNull;
if (_layer2) then {
	_item14 = _item12 createUnit ["O_Soldier_F",[2006.2,2365.87,-1.90735e-06],[],0,"CAN_COLLIDE"];
	_this = _item14;
	_objects pushback _this;
	_objectIDs pushback 14;
	_this setPosWorld [2006.2,2365.92,23.9925];
	_this setVectorDirAndUp [[-0.944438,0.328691,0],[0,0,1]];
	_this setSkill 0.4;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Qadeer Kakar";;
	_this setface "PersianHead_A3_02";;
	_this setspeaker "male02per";;
	_this setpitch 1.02939;;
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

private _item16 = objNull;
if (_layer2) then {
	_item16 = _item15 createUnit ["O_Soldier_GL_F",[2017.22,2359.7,0],[],0,"CAN_COLLIDE"];
	_item15 selectLeader _item16;
	_this = _item16;
	_objects pushback _this;
	_objectIDs pushback 16;
	_this setPosWorld [2017.22,2359.75,23.7599];
	_this setVectorDirAndUp [[0.986234,0.165357,0],[0,0,1]];
	_this setSkill 0.45;
	_this setRank "CORPORAL";
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Abdul-Qadir Masood";;
	_this setface "PersianHead_A3_01";;
	_this setspeaker "Male01PER";;
	_this setpitch 1.04549;;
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

private _item17 = objNull;
if (_layer2) then {
	_item17 = _item15 createUnit ["O_Soldier_F",[2016.07,2354.44,0],[],0,"CAN_COLLIDE"];
	_this = _item17;
	_objects pushback _this;
	_objectIDs pushback 17;
	_this setPosWorld [2016.07,2354.49,22.9989];
	_this setVectorDirAndUp [[0.986234,0.165357,0],[0,0,1]];
	_this setSkill 0.4;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Mahmood Ghafurzai";;
	_this setface "PersianHead_A3_03";;
	_this setspeaker "Male01PER";;
	_this setpitch 1.00185;;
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

private _item19 = objNull;
if (_layer2) then {
	_item19 = createVehicle ["O_G_Offroad_01_F",[2010.16,2359.06,-0.00600052],[],0,"CAN_COLLIDE"];
	_this = _item19;
	_objects pushback _this;
	_objectIDs pushback 19;
	_this setPosWorld [2010.11,2358.88,24.9218];
	_this setVectorDirAndUp [[0.971928,-0.235169,-0.007229],[-0.0249905,-0.133737,0.990702]];
	_this lock 2;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && {10 != getWaterLeakiness _this}) then {[_this, 10] remoteExec ['setWaterLeakiness', _this]};
	[_this, -1] remoteExec ['limitSpeed', _this];
	[_this, 1] remoteExec ['setFuelConsumptionCoef', _this];
	[_this,"[[[[],[]],[[],[]],[[],[]],[[],[]]],false]"] call bis_fnc_initAmmoBox;;
	;
};

private _item8 = objNull;
if (_layer2) then {
	_item8 = createVehicle ["Land_BagBunker_Small_F",[2008.82,2372.7,0],[],0,"CAN_COLLIDE"];
	_this = _item8;
	_objects pushback _this;
	_objectIDs pushback 8;
	_this setPosWorld [2008.82,2372.7,25.8498];
	_this setVectorDirAndUp [[0.32647,-0.930731,-0.164796],[-0.0846865,-0.20245,0.975624]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
	;
};

private _item9 = objNull;
if (_layer2) then {
	_item9 = createVehicle ["Land_HBarrier_5_F",[2013.85,2370.92,0],[],0,"CAN_COLLIDE"];
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setPosWorld [2013.85,2370.92,25.9109];
	_this setVectorDirAndUp [[-0.506618,-0.842399,-0.183582],[-0.155582,-0.12011,0.980494]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	;
};

private _item10 = objNull;
if (_layer2) then {
	_item10 = createVehicle ["Land_HBarrier_5_F",[2018.67,2367.84,0],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setPosWorld [2018.67,2367.84,26.2746];
	_this setVectorDirAndUp [[-0.506811,-0.828719,-0.237417],[-0.153171,-0.184458,0.970832]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	;
};

private _item11 = objNull;
if (_layer2) then {
	_item11 = createVehicle ["Land_HBarrier_5_F",[1998.93,2355.19,0],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setPosWorld [1998.93,2355.19,21.9107];
	_this setVectorDirAndUp [[0.928699,0.299694,0.218407],[-0.150757,-0.232976,0.960726]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	;
};

private _item18 = objNull;
if (_layer2) then {
	_item18 = createSimpleObject ["O_supplyCrate_F",[2013.98,2365.46,24.461]];
	_this = _item18;
	_objects pushback _this;
	_objectIDs pushback 18;
	_this setPosWorld [2013.98,2365.46,25.3428];
	_this setVectorDirAndUp [[-0.42618,-0.892103,-0.150075],[-0.0945774,-0.121048,0.988131]];
	    if (is3DEN) then    {        _this addEventHandler ['AttributesChanged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];        _this addEventHandler ['Dragged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];    };    if (!isMultiplayer && 1 != 1) then {[_this, 1] spawn {sleep 0.5; (_this select 0) setObjectScale (_this select 1)}};;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Triggers
private _triggers = [];
private _triggerIDs = [];

private _item1 = objNull;
if (_layer0) then {
	_item1 = createTrigger ["EmptyDetector",[2007.99,2353.47,1.95997],true];
	_this = _item1;
	_triggers pushback _this;
	_triggerIDs pushback 1;
	_item1 setPosATL [2007.99,2353.47,1.95997];
	_this setTriggerArea [150,150,0,false,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_firstmission_main = _this;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Group attributes (applied only once group units exist)
_this = _item12;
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
_this = _item15;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	                            if (isNil 'CBA_fnc_setCallsign') then {                                _this setGroupId ["Alpha 1-2"];                            } else {                                [_this, "Alpha 1-2"] call CBA_fnc_setCallsign;                            };;
	_this enableDynamicSimulation true;
	if (!is3DEN && 0 > 0) then {[_this, getPosATL (leader _this), 0] call BIS_fnc_taskPatrol};
	;
	            if (!is3DEN && isServer && (["","Default","Alpha 1-2",true,true]#0 != '')) then            {                ["","Default","Alpha 1-2",true,true] params                [                    ['_type', ''],                    ['_color', 'Default'],                    ['_markerText', groupID _this],                    ['_showGroupSize', true],                    ['_showVehicle', true]                ];                private _marker = createMarkerLocal                [                    format ['ENH_Group_Marker_["","Default","Alpha 1-2",true,true]', hashValue systemTime],                    [0, 0]                ];                _markerText = _markerText call BIS_fnc_localize;                _marker setMarkerTypeLocal _type;                _marker setMarkerColorLocal _color;                if (isNil 'ENH_GroupMarker_Initialized') then                {                    ENH_GroupMarker_Initialized = true;                    ENH_GroupMarker_Markers = createHashMap;                    ENH_GroupMarker_LastFrame = 0;                    ENH_GroupMarker_FrameInterval = 5;                    addMissionEventHandler                    [                        'EachFrame',                        {                            if (ENH_GroupMarker_LastFrame + ENH_GroupMarker_FrameInterval <= diag_frameNo) then                            {                                ENH_GroupMarker_LastFrame = diag_frameNo;                                ENH_GroupMarker_Markers apply                                {                                    values _y params keys _y;                                    if (_group getVariable ['ENH_GroupMarker_Update', false]) then {continue};                                    if (markerShape _x == '' || {isNull _group}) then                                    {                                        ENH_GroupMarker_Markers deleteAt _x;                                    }                                    else                                    {                                        private _leader = leader _group;                                        private _textExt = '';                                        if (_showVehicle && {!isNull objectParent _leader}) then                                        {                                            _textExt = format ['[["","Default","Alpha 1-2",true,true]]', getText (configOf objectParent _leader >> 'displayName')];                                        };                                        if (_showGroupSize) then                                        {                                            _textExt = format ['["","Default","Alpha 1-2",true,true] []',_textExt, count units _group];                                        };                                        _x setMarkerTextLocal format ['["","Default","Alpha 1-2",true,true] ', _markerText, _textExt];                                        _x setMarkerPos _leader;                                    };                                };                            };                        }                    ];                };                ENH_GroupMarker_Markers set                [                    _marker,                    createHashMapFromArray                    [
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
if (_layer2) then {missionNamespace setVariable ["RPG_quest_lurpg_quest_stratis_firstmission_main",[[_item13,_item14,_item16,_item17,_item19,_item8,_item9,_item10,_item11,_item18],[]]];};
if (_layer0) then {missionNamespace setVariable ["RPG_quest_lurpg_quest_stratis_firstmission_bootstrap",[[_item1],[]]];};


///////////////////////////////////////////////////////////////////////////////////////////
// Crews


///////////////////////////////////////////////////////////////////////////////////////////
// Vehicle cargo


///////////////////////////////////////////////////////////////////////////////////////////
// Connections


///////////////////////////////////////////////////////////////////////////////////////////
// Inits (executed only once all entities exist; isNil used to ensure non-scheduled environment)
isNil {
};


///////////////////////////////////////////////////////////////////////////////////////////
// Module activations (only once everything is spawned and connected)


///////////////////////////////////////////////////////////////////////////////////////////
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs]]
