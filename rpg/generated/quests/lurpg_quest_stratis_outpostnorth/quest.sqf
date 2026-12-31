// Export of 'RPG_quest_lurpg_quest_stratis_outpostnorth.Stratis' by lele on v0.9

///////////////////////////////////////////////////////////////////////////////////////////
// Init
params [["_layerWhiteList",[],[[]]],["_layerBlacklist",[],[[]]],["_posCenter",[0,0,0],[[]]],["_dir",0,[0]],["_idBlacklist",[],[[]]]];
private _allWhitelisted = _layerWhiteList isEqualTo [];
private _layerRoot = (_allWhitelisted || {true in _layerWhiteList}) && {!(true in _layerBlackList)};
private _layer437 = (_allWhitelisted || {"main" in _layerWhiteList}) && {!("main" in _layerBlackList)};
private _layer0 = (_allWhitelisted || {"bootstrap" in _layerWhiteList}) && {!("bootstrap" in _layerBlackList)};


///////////////////////////////////////////////////////////////////////////////////////////
// Markers
private _markers = [];
private _markerIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Groups
private _groups = [];
private _groupIDs = [];

private _item8 = grpNull;
if (_layer437) then {
	_item8 = createGroup east;
	_this = _item8;
	_groups pushback _this;
	_groupIDs pushback 8;
};

private _item17 = grpNull;
if (_layer437) then {
	_item17 = createGroup east;
	_this = _item17;
	_groups pushback _this;
	_groupIDs pushback 17;
};

private _item441 = grpNull;
if (_layer437) then {
	_item441 = createGroup east;
	_this = _item441;
	_groups pushback _this;
	_groupIDs pushback 441;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Objects
private _objects = [];
private _objectIDs = [];

private _item402 = objNull;
if (_layer437) then {
	_item402 = createVehicle ["Land_Campfire_F",[1959.69,2991.53,0],[],0,"CAN_COLLIDE"];
	_this = _item402;
	_objects pushback _this;
	_objectIDs pushback 402;
	_this setPosWorld [1959.69,2991.53,2.9647];
	_this setVectorDirAndUp [[0.279328,-0.960038,0.0174127],[0.014992,0.0224929,0.999635]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	;
};

private _item403 = objNull;
if (_layer437) then {
	_item403 = createVehicle ["Land_TentA_F",[1955.86,2987.74,0],[],0,"CAN_COLLIDE"];
	_this = _item403;
	_objects pushback _this;
	_objectIDs pushback 403;
	_this setPosWorld [1955.86,2987.74,3.53195];
	_this setVectorDirAndUp [[-0.698025,-0.71528,-0.0337122],[-0.0149918,-0.0324712,0.99936]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
	;
};

private _item404 = objNull;
if (_layer437) then {
	_item404 = createVehicle ["Land_TentA_F",[1959.03,2985.8,0],[],0,"CAN_COLLIDE"];
	_this = _item404;
	_objects pushback _this;
	_objectIDs pushback 404;
	_this setPosWorld [1959.03,2985.8,3.33201];
	_this setVectorDirAndUp [[-0.250885,-0.967303,-0.0371626],[0.0349868,-0.0474264,0.998262]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
	;
};

private _item405 = objNull;
if (_layer437) then {
	_item405 = createVehicle ["Land_WoodPile_F",[1960.86,2996.61,0],[],0,"CAN_COLLIDE"];
	_this = _item405;
	_objects pushback _this;
	_objectIDs pushback 405;
	_this setPosWorld [1960.86,2996.61,2.88047];
	_this setVectorDirAndUp [[0.668404,-0.743647,-0.0150399],[0.0224956,0,0.999747]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
	;
};

private _item406 = objNull;
if (_layer437) then {
	_item406 = createSimpleObject ["Land_WoodenLog_F",[1958.42,2993,2.74136]];
	_this = _item406;
	_objects pushback _this;
	_objectIDs pushback 406;
	_this setPosWorld [1958.42,2993,3.00454];
	_this setVectorDirAndUp [[-0.56072,-0.827793,0.018753],[0.014992,0.0124948,0.99981]];
	    if (is3DEN) then    {        _this addEventHandler ['AttributesChanged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];        _this addEventHandler ['Dragged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];    };    if (!isMultiplayer && 1 != 1) then {[_this, 1] spawn {sleep 0.5; (_this select 0) setObjectScale (_this select 1)}};;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
};

private _item407 = objNull;
if (_layer437) then {
	_item407 = createSimpleObject ["Land_Axe_F",[1960.33,2995.87,2.63597]];
	_this = _item407;
	_objects pushback _this;
	_objectIDs pushback 407;
	_this setPosWorld [1960.33,2995.87,2.66312];
	_this setVectorDirAndUp [[0.420328,0.906803,-0.0321294],[0.0224956,0.0249842,0.999435]];
	    if (is3DEN) then    {        _this addEventHandler ['AttributesChanged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];        _this addEventHandler ['Dragged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];    };    if (!isMultiplayer && 1 != 1) then {[_this, 1] spawn {sleep 0.5; (_this select 0) setObjectScale (_this select 1)}};;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
};

private _item417 = objNull;
if (_layer437) then {
	_item417 = createVehicle ["Land_TentA_F",[1953.53,2990.88,0.000999928],[],0,"CAN_COLLIDE"];
	_this = _item417;
	_objects pushback _this;
	_objectIDs pushback 417;
	_this setPosWorld [1953.53,2990.88,3.37786];
	_this setVectorDirAndUp [[-0.965949,-0.258663,-0.00591472],[-0.0174873,0.042462,0.998945]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
	;
};

private _item423 = objNull;
if (_layer437) then {
	_item423 = createSimpleObject ["Land_Basket_F",[1953.26,2992.72,2.78479]];
	_this = _item423;
	_objects pushback _this;
	_objectIDs pushback 423;
	_this setPosWorld [1953.26,2992.72,3.12867];
	_this setVectorDirAndUp [[-0.877999,0.478508,0.0121336],[-0.0174873,-0.0573983,0.998198]];
	    if (is3DEN) then    {        _this addEventHandler ['AttributesChanged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];        _this addEventHandler ['Dragged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];    };    if (!isMultiplayer && 1 != 1) then {[_this, 1] spawn {sleep 0.5; (_this select 0) setObjectScale (_this select 1)}};;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
};

private _item424 = objNull;
if (_layer437) then {
	_item424 = createVehicle ["Land_Sack_F",[1952.62,2991.91,0.0109999],[],0,"CAN_COLLIDE"];
	_this = _item424;
	_objects pushback _this;
	_objectIDs pushback 424;
	_this setPosWorld [1952.62,2991.91,3.14302];
	_this setVectorDirAndUp [[0.4228,-0.905167,0.0437359],[-0.0137004,0.0418717,0.999029]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
	;
};

private _item430 = objNull;
if (_layer437) then {
	_item430 = createSimpleObject ["Land_WoodenBox_F",[1962.12,2991.47,2.73827]];
	_this = _item430;
	_objects pushback _this;
	_objectIDs pushback 430;
	_this setPosWorld [1962.12,2991.47,2.73827];
	_this setVectorDirAndUp [[-0.999111,0.0388386,0.0163863],[0.0199999,0.0945585,0.995318]];
	    if (is3DEN) then    {        _this addEventHandler ['AttributesChanged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];        _this addEventHandler ['Dragged3DEN',        {            params ['_object'];            _object setObjectScale ((_object get3DENAttribute 'ENH_objectScaling') # 0);        }];    };    if (!isMultiplayer && 1 != 1) then {[_this, 1] spawn {sleep 0.5; (_this select 0) setObjectScale (_this select 1)}};;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	_this allowdamage false;;
	;
};

private _item439 = objNull;
if (_layer437) then {
	_item439 = createVehicle ["Land_BagBunker_Tower_F",[1951.83,2977.77,2.38419e-07],[],0,"CAN_COLLIDE"];
	_this = _item439;
	_objects pushback _this;
	_objectIDs pushback 439;
	_this setPosWorld [1951.83,2977.77,5.04083];
	_this setVectorDirAndUp [[-0.76446,0.644671,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this enableSimulation false;
	;
	;
};

private _item9 = objNull;
if (_layer437) then {
	_item9 = _item8 createUnit ["O_Soldier_TL_F",[1961.41,3016.99,-4.76837e-07],[],0,"CAN_COLLIDE"];
	_item8 selectLeader _item9;
	_this = _item9;
	_objects pushback _this;
	_objectIDs pushback 9;
	_this setPosWorld [1961.41,3017.04,5.52121];
	_this setVectorDirAndUp [[-0.973734,0.227688,0],[0,0,1]];
	_this setRank "SERGEANT";
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Idris Zakhilwal";;
	_this setface "PersianHead_A3_02";;
	_this setspeaker "Male03PER";;
	_this setpitch 0.99;;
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

private _item10 = objNull;
if (_layer437) then {
	_item10 = _item8 createUnit ["O_Soldier_AR_F",[1967.42,3020.72,4.76837e-07],[],0,"CAN_COLLIDE"];
	_this = _item10;
	_objects pushback _this;
	_objectIDs pushback 10;
	_this setPosWorld [1967.42,3020.77,4.60805];
	_this setVectorDirAndUp [[-0.973734,0.227688,0],[0,0,1]];
	_this setSkill 0.45;
	_this setRank "CORPORAL";
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Latif Adel";;
	_this setface "PersianHead_A3_02";;
	_this setspeaker "male01per";;
	_this setpitch 1.04784;;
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

private _item11 = objNull;
if (_layer437) then {
	_item11 = _item8 createUnit ["O_Soldier_GL_F",[1965.14,3010.98,-2.38419e-07],[],0,"CAN_COLLIDE"];
	_this = _item11;
	_objects pushback _this;
	_objectIDs pushback 11;
	_this setPosWorld [1965.14,3011.03,3.21537];
	_this setVectorDirAndUp [[-0.973734,0.227688,0],[0,0,1]];
	_this setSkill 0.4;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Karim Kakar";;
	_this setface "PersianHead_A3_02";;
	_this setspeaker "male01per";;
	_this setpitch 0.956348;;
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

private _item12 = objNull;
if (_layer437) then {
	_item12 = _item8 createUnit ["O_Soldier_LAT_F",[1973.43,3024.45,4.76837e-07],[],0,"CAN_COLLIDE"];
	_this = _item12;
	_objects pushback _this;
	_objectIDs pushback 12;
	_this setPosWorld [1973.43,3024.5,3.81787];
	_this setVectorDirAndUp [[-0.973734,0.227688,0],[0,0,1]];
	_this setSkill 0.4;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Amir Khalili";;
	_this setface "PersianHead_A3_02";;
	_this setspeaker "male03per";;
	_this setpitch 0.952304;;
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

private _item450 = objNull;
if (_layer437) then {
	_item450 = _item17 createUnit ["O_Soldier_GL_F",[1945.96,2970.64,0],[],0,"CAN_COLLIDE"];
	_item17 selectLeader _item450;
	_this = _item450;
	_objects pushback _this;
	_objectIDs pushback 450;
	_this setPosWorld [1945.96,2970.69,2.72358];
	_this setVectorDirAndUp [[0.773177,-0.634191,0],[0,0,1]];
	_this setSkill 0.45;
	_this setRank "CORPORAL";
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Adil Habibzai";;
	_this setface "PersianHead_A3_03";;
	_this setspeaker "Male02PER";;
	_this setpitch 0.97;;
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

private _item451 = objNull;
if (_layer437) then {
	_item451 = _item17 createUnit ["O_Soldier_F",[1942.42,2967.99,0],[],0,"CAN_COLLIDE"];
	_this = _item451;
	_objects pushback _this;
	_objectIDs pushback 451;
	_this setPosWorld [1942.42,2968.04,2.71667];
	_this setVectorDirAndUp [[0.520816,-0.853669,0],[0,0,1]];
	_this setSkill 0.4;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Sibhatullah Faruqi";;
	_this setface "PersianHead_A3_02";;
	_this setspeaker "Male02PER";;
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

private _item440 = objNull;
if (_layer437) then {
	_item440 = _item441 createUnit ["O_Soldier_F",[1952.92,2976.08,2.754],[],0,"CAN_COLLIDE"];
	_item441 selectLeader _item440;
	_this = _item440;
	_objects pushback _this;
	_objectIDs pushback 440;
	_this setPosWorld [1952.92,2976.13,5.61239];
	_this setVectorDirAndUp [[0.680388,-0.732852,0],[0,0,1]];
	_this setSkill 0.372676;
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Faisal Noori";;
	_this setface "PersianHead_A3_03";;
	_this setspeaker "Male03PER";;
	_this setpitch 0.97;;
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


///////////////////////////////////////////////////////////////////////////////////////////
// Triggers
private _triggers = [];
private _triggerIDs = [];

private _item1 = objNull;
if (_layer0) then {
	_item1 = createTrigger ["EmptyDetector",[1959.17,2994.02,0],true];
	_this = _item1;
	_triggers pushback _this;
	_triggerIDs pushback 1;
	_item1 setPosATL [1959.17,2994.02,0];
	_this setTriggerArea [250,140,145.122,true,-1];
	_this setTriggerActivation ["ANYPLAYER","PRESENT",false];
	RPG_quest_lurpg_quest_stratis_outpostnorth_main = _this;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Group attributes (applied only once group units exist)
_this = _item8;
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
_this = _item17;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	                            if (isNil 'CBA_fnc_setCallsign') then {                                _this setGroupId ["Alpha 1-2"];                            } else {                                [_this, "Alpha 1-2"] call CBA_fnc_setCallsign;                            };;
	_this setFormation "LINE";
	_this setSpeedMode "LIMITED";
	_this enableDynamicSimulation true;
	if (!is3DEN && 0 > 0) then {[_this, getPosATL (leader _this), 0] call BIS_fnc_taskPatrol};
	;
	            if (!is3DEN && isServer && (["","Default","Alpha 1-2",true,true]#0 != '')) then            {                ["","Default","Alpha 1-2",true,true] params                [                    ['_type', ''],                    ['_color', 'Default'],                    ['_markerText', groupID _this],                    ['_showGroupSize', true],                    ['_showVehicle', true]                ];                private _marker = createMarkerLocal                [                    format ['ENH_Group_Marker_["","Default","Alpha 1-2",true,true]', hashValue systemTime],                    [0, 0]                ];                _markerText = _markerText call BIS_fnc_localize;                _marker setMarkerTypeLocal _type;                _marker setMarkerColorLocal _color;                if (isNil 'ENH_GroupMarker_Initialized') then                {                    ENH_GroupMarker_Initialized = true;                    ENH_GroupMarker_Markers = createHashMap;                    ENH_GroupMarker_LastFrame = 0;                    ENH_GroupMarker_FrameInterval = 5;                    addMissionEventHandler                    [                        'EachFrame',                        {                            if (ENH_GroupMarker_LastFrame + ENH_GroupMarker_FrameInterval <= diag_frameNo) then                            {                                ENH_GroupMarker_LastFrame = diag_frameNo;                                ENH_GroupMarker_Markers apply                                {                                    values _y params keys _y;                                    if (_group getVariable ['ENH_GroupMarker_Update', false]) then {continue};                                    if (markerShape _x == '' || {isNull _group}) then                                    {                                        ENH_GroupMarker_Markers deleteAt _x;                                    }                                    else                                    {                                        private _leader = leader _group;                                        private _textExt = '';                                        if (_showVehicle && {!isNull objectParent _leader}) then                                        {                                            _textExt = format ['[["","Default","Alpha 1-2",true,true]]', getText (configOf objectParent _leader >> 'displayName')];                                        };                                        if (_showGroupSize) then                                        {                                            _textExt = format ['["","Default","Alpha 1-2",true,true] []',_textExt, count units _group];                                        };                                        _x setMarkerTextLocal format ['["","Default","Alpha 1-2",true,true] ', _markerText, _textExt];                                        _x setMarkerPos _leader;                                    };                                };                            };                        }                    ];                };                ENH_GroupMarker_Markers set                [                    _marker,                    createHashMapFromArray                    [
                        ['_group', _this],                        ['_markerText', _markerText],                        ['_showGroupSize', _showGroupSize],                        ['_showVehicle', _showVehicle]                    ]                ];            };
	;
};
_this = _item441;
if !(units _this isEqualTo []) then {
	[_this,0] setWaypointPosition [position leader _this,0];
	                            if (isNil 'CBA_fnc_setCallsign') then {                                _this setGroupId ["Alpha 1-3"];                            } else {                                [_this, "Alpha 1-3"] call CBA_fnc_setCallsign;                            };;
	_this enableDynamicSimulation true;
	if (!is3DEN && 0 > 0) then {[_this, getPosATL (leader _this), 0] call BIS_fnc_taskPatrol};
	;
	            if (!is3DEN && isServer && (["","Default","Alpha 1-3",true,true]#0 != '')) then            {                ["","Default","Alpha 1-3",true,true] params                [                    ['_type', ''],                    ['_color', 'Default'],                    ['_markerText', groupID _this],                    ['_showGroupSize', true],                    ['_showVehicle', true]                ];                private _marker = createMarkerLocal                [                    format ['ENH_Group_Marker_["","Default","Alpha 1-3",true,true]', hashValue systemTime],                    [0, 0]                ];                _markerText = _markerText call BIS_fnc_localize;                _marker setMarkerTypeLocal _type;                _marker setMarkerColorLocal _color;                if (isNil 'ENH_GroupMarker_Initialized') then                {                    ENH_GroupMarker_Initialized = true;                    ENH_GroupMarker_Markers = createHashMap;                    ENH_GroupMarker_LastFrame = 0;                    ENH_GroupMarker_FrameInterval = 5;                    addMissionEventHandler                    [                        'EachFrame',                        {                            if (ENH_GroupMarker_LastFrame + ENH_GroupMarker_FrameInterval <= diag_frameNo) then                            {                                ENH_GroupMarker_LastFrame = diag_frameNo;                                ENH_GroupMarker_Markers apply                                {                                    values _y params keys _y;                                    if (_group getVariable ['ENH_GroupMarker_Update', false]) then {continue};                                    if (markerShape _x == '' || {isNull _group}) then                                    {                                        ENH_GroupMarker_Markers deleteAt _x;                                    }                                    else                                    {                                        private _leader = leader _group;                                        private _textExt = '';                                        if (_showVehicle && {!isNull objectParent _leader}) then                                        {                                            _textExt = format ['[["","Default","Alpha 1-3",true,true]]', getText (configOf objectParent _leader >> 'displayName')];                                        };                                        if (_showGroupSize) then                                        {                                            _textExt = format ['["","Default","Alpha 1-3",true,true] []',_textExt, count units _group];                                        };                                        _x setMarkerTextLocal format ['["","Default","Alpha 1-3",true,true] ', _markerText, _textExt];                                        _x setMarkerPos _leader;                                    };                                };                            };                        }                    ];                };                ENH_GroupMarker_Markers set                [                    _marker,                    createHashMapFromArray                    [
                        ['_group', _this],                        ['_markerText', _markerText],                        ['_showGroupSize', _showGroupSize],                        ['_showVehicle', _showVehicle]                    ]                ];            };
	;
};


///////////////////////////////////////////////////////////////////////////////////////////
// Waypoints
private _waypoints = [];
private _waypointIDs = [];

private _item13 = [];
if (_layer437) then {
	_item13 = _item8 addWaypoint [[1931.02,2990.76,0],0];
	_this = _item13;
	_waypoints pushback _this;
	_waypointIDs pushback 13;
	_this setWaypointType "MOVE";
	_this setWaypointCombatMode "RED";
	_this setWaypointBehaviour "SAFE";
	_this setWaypointFormation "COLUMN";
	_this setWaypointSpeed "LIMITED";
};

private _item14 = [];
if (_layer437) then {
	_item14 = _item8 addWaypoint [[1960.31,2970.72,-9.05991e-06],0];
	_this = _item14;
	_waypoints pushback _this;
	_waypointIDs pushback 14;
	_this setWaypointType "MOVE";
};

private _item15 = [];
if (_layer437) then {
	_item15 = _item8 addWaypoint [[1993.67,2997.96,7.15256e-06],0];
	_this = _item15;
	_waypoints pushback _this;
	_waypointIDs pushback 15;
	_this setWaypointType "MOVE";
};

private _item16 = [];
if (_layer437) then {
	_item16 = _item8 addWaypoint [[1962.62,3019.91,0],0];
	_this = _item16;
	_waypoints pushback _this;
	_waypointIDs pushback 16;
	_this setWaypointType "CYCLE";
};

private _item442 = [];
if (_layer437) then {
	_item442 = _item17 addWaypoint [[1970.64,2947.63,3.48091e-05],0];
	_this = _item442;
	_waypoints pushback _this;
	_waypointIDs pushback 442;
	_this setWaypointType "MOVE";
};

private _item443 = [];
if (_layer437) then {
	_item443 = _item17 addWaypoint [[2018.89,3000.23,-9.53674e-07],0];
	_this = _item443;
	_waypoints pushback _this;
	_waypointIDs pushback 443;
	_this setWaypointType "MOVE";
};

private _item444 = [];
if (_layer437) then {
	_item444 = _item17 addWaypoint [[1967.65,3033.64,-1.62125e-05],0];
	_this = _item444;
	_waypoints pushback _this;
	_waypointIDs pushback 444;
	_this setWaypointType "MOVE";
};

private _item445 = [];
if (_layer437) then {
	_item445 = _item17 addWaypoint [[1939.06,2978,0],0];
	_this = _item445;
	_waypoints pushback _this;
	_waypointIDs pushback 445;
	_this setWaypointType "CYCLE";
};


///////////////////////////////////////////////////////////////////////////////////////////
// Logics
private _logics = [];
private _logicIDs = [];


///////////////////////////////////////////////////////////////////////////////////////////
// Layers
if (_layer437) then {missionNamespace setVariable ["RPG_quest_lurpg_quest_stratis_outpostnorth_main",[[_item402,_item403,_item404,_item405,_item406,_item407,_item417,_item423,_item424,_item430,_item439,_item9,_item10,_item11,_item12,_item450,_item451,_item440],[]]];};
if (_layer0) then {missionNamespace setVariable ["RPG_quest_lurpg_quest_stratis_outpostnorth_bootstrap",[[_item1],[]]];};


///////////////////////////////////////////////////////////////////////////////////////////
// Crews


///////////////////////////////////////////////////////////////////////////////////////////
// Vehicle cargo


///////////////////////////////////////////////////////////////////////////////////////////
// Connections


///////////////////////////////////////////////////////////////////////////////////////////
// Inits (executed only once all entities exist; isNil used to ensure non-scheduled environment)
isNil {
	if !(isnull _item402) then {
		this = _item402;
		this inflame true;;
	};
	if !(isnull _item439) then {
		this = _item439;
		this setVariable ["RPG_keepAfterQuest", true];;
	};
};


///////////////////////////////////////////////////////////////////////////////////////////
// Module activations (only once everything is spawned and connected)


///////////////////////////////////////////////////////////////////////////////////////////
[[_objects,_groups,_triggers,_waypoints,_logics,_markers],[_objectIDs,_groupIDs,_triggerIDs,_waypointIDs,_logicIDs,_markerIDs]]
