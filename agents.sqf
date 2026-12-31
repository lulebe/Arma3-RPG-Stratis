
private _layerRoot = true;
private _agents = [];

private _agent0 = objNull;
if (_layerRoot) then 
{
	_agent0 = createAgent ['C_Man_formal_3_F', [2861.77,6103.73,0.341], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent0;
	_this = _agent0;
	_this setPosWorld [2861.77,6103.78,3.02949];
	_this setVectorDirAndUp [[0.487296,-0.873237,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Sotiris Manelia";;
	_this setface "Mavros";;
	_this setspeaker "Male05GRE";;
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


isNil 
{
	if !(isnull _agent0) then 
	{
		this = _agent0;
		[this, ["gear_uniform", "gear_vest", "gear_headgear", "gear_backpack"], "Clothing Supplies"] call RPG_fnc_registerMerchant;;
	};
};

private _agent1 = objNull;
if (_layerRoot) then 
{
	_agent1 = createAgent ['C_Man_UtilityWorker_01_F', [2686.36,5791.1,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent1;
	_this = _agent1;
	_this setPosWorld [2686.36,5791.15,2.60144];
	_this setVectorDirAndUp [[-0.6061,0.795389,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Argyris Savalas";;
	_this setface "WhiteHead_14";;
	_this setspeaker "Male05GRE";;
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
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['Engineer', true]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['ExplosiveSpecialist', false]] remoteExec ['setUnitTrait', _this]};
	[_this, ['UAVHacker', false]] remoteExec ['setUnitTrait', _this];
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['CamouflageCoef', 1]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['AudibleCoef', 1]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['LoadCoef', 1]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['StaminaDrainCoef', 1]] remoteExec ['setUnitTrait', _this]};
	;
};


isNil 
{
	if !(isnull _agent1) then 
	{
		this = _agent1;
		[this, ["vehicle_civilian", "vehicle_light", "vehicle_support"], "Car Dealer"] call RPG_fnc_registerMerchant;;
	};
};

private _agent2 = objNull;
if (_layerRoot) then 
{
	_agent2 = createAgent ['C_Man_casual_2_F', [3071.97,5919.31,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent2;
	_this = _agent2;
	_this setPosWorld [3071.97,5919.35,2.70519];
	_this setVectorDirAndUp [[-0.569252,-0.814737,-0.110251],[-0.0822168,-0.0770146,0.993634]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Gekas Lara";;
	_this setface "Mavros";;
	_this setspeaker "Male05GRE";;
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


isNil 
{
	if !(isnull _agent2) then 
	{
		this = _agent2;
		[this, ["driving"]] call RPG_fnc_registerSkillTeacher;;
	};
};

private _agent3 = objNull;
if (_layerRoot) then 
{
	_agent3 = createAgent ['C_Man_smart_casual_2_F', [2885.17,6100.11,0.186], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent3;
	_this = _agent3;
	_this setPosWorld [2885.17,6100.16,2.91452];
	_this setVectorDirAndUp [[-0.0527543,-0.998608,6.35328e-05],[0.00120432,0,0.999999]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Evangelos Mylonaki";;
	_this setface "GreekHead_A3_06";;
	_this setspeaker "Male05GRE";;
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


isNil 
{
	if !(isnull _agent3) then 
	{
		this = _agent3;
		[this, ["gear_attachments", "gear_optics", "gear_utility"], "Utility Shop"] call RPG_fnc_registerMerchant;;
	};
};

private _agent4 = objNull;
if (_layerRoot) then 
{
	_agent4 = createAgent ['C_Marshal_F', [2770.65,5753.87,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent4;
	_this = _agent4;
	_this setPosWorld [2783.264,5736.647,3.6];
	_this setVectorDirAndUp [[0.535532,-0.844515,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Harvey Johnson";;
	_this setface "GreekHead_A3_03";;
	_this setspeaker "Male05GRE";;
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


isNil 
{
	if !(isnull _agent4) then 
	{
		this = _agent4;
		[this, ["weapons", "explosives", "airStrike", "supplyDrop"]] call RPG_fnc_registerSkillTeacher;;
	};
};

private _agent5 = objNull;
if (_layerRoot) then 
{
	_agent5 = createAgent ['C_man_sport_3_F', [2858.46,6010.46,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent5;
	_this = _agent5;
	_this setPosWorld [2858.46,6010.51,3.30146];
	_this setVectorDirAndUp [[0.847407,0.530944,-0.000789921],[0.00249607,-0.00249606,0.999994]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Thanos Tavoularis";;
	_this setface "GreekHead_A3_01";;
	_this setspeaker "Male05GRE";;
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


isNil 
{
	if !(isnull _agent5) then 
	{
		this = _agent5;
		[this, ["stamina", "strength"]] call RPG_fnc_registerSkillTeacher;;
	};
};

private _agent6 = objNull;
if (_layerRoot) then 
{
	_agent6 = createAgent ['C_Man_Paramedic_01_F', [2951.44,6018.26,0.366], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent6;
	_this = _agent6;
	_this setPosWorld [2951.44,6018.31,3.71744];
	_this setVectorDirAndUp [[-0.996092,0.0883204,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Orestis Gikas";;
	_this setface "WhiteHead_07";;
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
	if (!isClass (configFile >> 'CfgPatches' >> 'ace_common') || isClass (configFile >> 'CfgPatches' >> 'ace_nomedical')) then {[_this, ['Medic', true]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['Engineer', false]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['ExplosiveSpecialist', false]] remoteExec ['setUnitTrait', _this]};
	[_this, ['UAVHacker', false]] remoteExec ['setUnitTrait', _this];
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['CamouflageCoef', 1]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['AudibleCoef', 1]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['LoadCoef', 1]] remoteExec ['setUnitTrait', _this]};
	if !(isClass (configFile >> 'CfgPatches' >> 'ace_common')) then {[_this, ['StaminaDrainCoef', 1]] remoteExec ['setUnitTrait', _this]};
	;
};


isNil 
{
	if !(isnull _agent6) then 
	{
		this = _agent6;
		[this, ["medical"]] call RPG_fnc_registerSkillTeacher;;
	};
};


private _agent7 = objNull;
if (_layerRoot) then 
{
	_agent7 = createAgent ['C_Man_casual_7_F_euro', [1973.58,2824.07,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent7;
	_this = _agent7;
	_this setPosWorld [1973.58,2824.12,24.7297];
	_this setVectorDirAndUp [[-0.997882,0.0650552,0],[0,0,1]];
	RPG_lu_npc_victor = _this;
	_this setVehicleVarName "RPG_lu_npc_victor";
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Victor";;
	_this setface "WhiteHead_07";;
	_this setpitch 1.02;;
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


isNil 
{
	if !(isnull _agent7) then 
	{
		this = _agent7;
		[this, ["gear_handgun"], "Victor"] call RPG_fnc_registerMerchant; [this, ["scavenger"]] call RPG_fnc_registerSkillTeacher;;
	};
};

private _agent8 = objNull;
if (_layerRoot) then 
{
	_agent8 = createAgent ['C_Farmer_01_enoch_F', [2053.07,2788.5,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent8;
	_this = _agent8;
	_this setPosWorld [2053.07,2788.55,6.13041];
	_this setVectorDirAndUp [[0.512597,-0.857686,-0.0402444],[0.0324748,-0.0274711,0.999095]];
	RPG_lu_npc_Carlo = _this;
	_this setVehicleVarName "RPG_lu_npc_Carlo";
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Carlo";;
	_this setface "WhiteHead_19";;
	_this setspeaker "Male02POL";;
	_this setpitch 1.02;;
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


isNil 
{
	if !(isnull _agent8) then 
	{
		this = _agent8;
		[this, ["vehicle_civilian"], "Carlo"] call RPG_fnc_registerMerchant; [this, ["driving", "negotiator"]] call RPG_fnc_registerSkillTeacher;;
	};
};

_agents;


_agents;
