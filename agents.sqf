
private _layerRoot = true;
private _agents = [];

private _agent0 = objNull;
if (_layerRoot) then 
{
	_agent0 = createAgent ['C_Man_formal_3_F', [2861.77,6103.73,0.341], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent0;
	_this = _agent0;
	_this setPosWorld [2861.77,6103.78,3.02946];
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
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent0 disableAI 'PATH';

isNil 
{
	if !(isnull _agent0) then 
	{
		this = _agent0;
		[this, ["gear_uniform", "gear_vest", "gear_headgear", "gear_backpack"], "Clothing Supplies"] call RPG_fnc_registerMerchant; [this, ["Sotiris Manelia, welcome. My grandfather sewed sails for half the boats in this harbour. Now there are no boats, so I sell clothes. Jackets, vests, backpacks. If it has a seam, I have it."]] call RPG_fnc_npcIntroduction;;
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
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent1 disableAI 'PATH';

isNil 
{
	if !(isnull _agent1) then 
	{
		this = _agent1;
		[this, ["vehicle_civilian", "vehicle_light", "vehicle_support"], "Car Dealer"] call RPG_fnc_registerMerchant; [this, ["Argyris. I used to fix the ferry engines, until the ferry stopped coming. So now I fix cars and sell them. They don't all look pretty, but every one of them starts."]] call RPG_fnc_npcIntroduction;;
	};
};

private _agent2 = objNull;
if (_layerRoot) then 
{
	_agent2 = createAgent ['C_Man_casual_2_F', [3071.97,5919.3,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent2;
	_this = _agent2;
	_this setPosWorld [3071.97,5919.35,2.7047];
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
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent2 disableAI 'PATH';

isNil 
{
	if !(isnull _agent2) then 
	{
		this = _agent2;
		[this, ["driving"]] call RPG_fnc_registerSkillTeacher; [this, ["You walked here? On this island? I'm Gekas, I drove the school bus for twenty years. Forty screaming kids on those mountain roads, and not one scratch. I can teach you to drive like that."]] call RPG_fnc_npcIntroduction; [this, "Driving School"] call RPG_fnc_npcMarkerTitle;;
	};
};

private _agent3 = objNull;
if (_layerRoot) then 
{
	_agent3 = createAgent ['C_Man_smart_casual_2_F', [2885.17,6100.11,0.186], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent3;
	_this = _agent3;
	_this setPosWorld [2885.17,6100.16,2.91451];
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
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent3 disableAI 'PATH';

isNil 
{
	if !(isnull _agent3) then 
	{
		this = _agent3;
		[this, ["gear_attachments", "gear_optics", "gear_utility"], "Utility Shop"] call RPG_fnc_registerMerchant; [this, ["Evangelos. I repaired cameras for the tourists. Haven't seen a tourist in a long time. But a lens is a lens. Scopes, lights, all the small things people forget until they need them."]] call RPG_fnc_npcIntroduction;;
	};
};

private _agent4 = objNull;
if (_layerRoot) then 
{
	_agent4 = createAgent ['C_Marshal_F', [2783.26,5736.6,-0.096], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent4;
	_this = _agent4;
	_this setPosWorld [2783.26,5736.65,3.59978];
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
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent4 disableAI 'PATH';

isNil 
{
	if !(isnull _agent4) then 
	{
		this = _agent4;
		[this, ["weapons", "explosives", "airStrike", "supplyDrop"]] call RPG_fnc_registerSkillTeacher; [this, ["gear_smg", "gear_rifle"], "Shooting Range"] call RPG_fnc_registerMerchant; [this, ["Harvey Johnson. Came here to retire, if you can believe that. Thirty years in uniform, and the war follows me to the beach. I built this range so I wouldn't get rusty. Shooting, explosives, calling in support. I'll show you, if you listen."]] call RPG_fnc_npcIntroduction;;
	};
};

private _agent5 = objNull;
if (_layerRoot) then 
{
	_agent5 = createAgent ['C_man_sport_3_F', [2858.46,6010.46,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent5;
	_this = _agent5;
	_this setPosWorld [2858.46,6010.51,3.30144];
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
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent5 disableAI 'PATH';

isNil 
{
	if !(isnull _agent5) then 
	{
		this = _agent5;
		[this, ["stamina", "strength"]] call RPG_fnc_registerSkillTeacher; [this, ["Hey, you look like you could use some exercise. I'm Thanos. I spend all my time here on the basketball court. I could show you some stuff."]] call RPG_fnc_npcIntroduction; [this, "Sports Ground"] call RPG_fnc_npcMarkerTitle;;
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
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent6 disableAI 'PATH';

isNil 
{
	if !(isnull _agent6) then 
	{
		this = _agent6;
		[this, ["medical"]] call RPG_fnc_registerSkillTeacher; [this, ["Orestis. I drive the ambulance. Actually, I am the ambulance, the others left on the last boat. I can't be everywhere. If you learn how to patch people up, that's one less call for me."]] call RPG_fnc_npcIntroduction; [this, "Ambulance"] call RPG_fnc_npcMarkerTitle;;
	};
};

private _agent7 = objNull;
if (_layerRoot) then 
{
	_agent7 = createAgent ['C_Man_casual_7_F_euro', [1973.58,2824.07,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent7;
	_this = _agent7;
	_this setPosWorld [1973.58,2824.12,24.7293];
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
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent7 disableAI 'PATH';

isNil 
{
	if !(isnull _agent7) then 
	{
		this = _agent7;
		[this, ["gear_handgun", "gear_smg"], "Victor"] call RPG_fnc_registerMerchant; [this, ["scavenger"]] call RPG_fnc_registerSkillTeacher;;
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
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent8 disableAI 'PATH';

isNil 
{
	if !(isnull _agent8) then 
	{
		this = _agent8;
		[this, ["vehicle_civilian"], "Carlo's Cars"] call RPG_fnc_registerMerchant; [this, ["driving"]] call RPG_fnc_registerSkillTeacher; [this, ["Carlo. My family has farmed this land for four generations, and I'm the first one who'd rather be under a tractor than on it. I've got a few old cars in better shape than they look. And if you can't drive, I'll teach you. You can't hit much out here."]] call RPG_fnc_npcIntroduction;;
	};
};

private _agent9 = objNull;
if (_layerRoot) then 
{
	_agent9 = createAgent ['C_man_sport_1_F', [1933.15,2701.35,4.165], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent9;
	_this = _agent9;
	_this setPosWorld [1933.15,2701.4,1.52805];
	_this setVectorDirAndUp [[0.812134,0.58347,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Sotiris Mastori";;
	_this setface "GreekHead_A3_09";;
	_this setspeaker "Male04GRE";;
	_this setpitch 1.01;;
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent9 disableAI 'PATH';

isNil 
{
	if !(isnull _agent9) then 
	{
		this = _agent9;
		[this, ["stamina", "strength"]] call RPG_fnc_registerSkillTeacher; [this, ["Sotiris Mastori. Every morning I swim from this pier to the point and back, soldiers or no soldiers. My brother went off to play guerrilla, and he gets out of breath on the stairs. You don't look much better. Want me to change that?"]] call RPG_fnc_npcIntroduction; [this, "Swimming Pier"] call RPG_fnc_npcMarkerTitle;;
	};
};

private _agent10 = objNull;
if (_layerRoot) then 
{
	_agent10 = createAgent ['C_Man_smart_casual_1_F_euro', [1996.48,2718.62,0.756], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent10;
	_this = _agent10;
	_this setPosWorld [1996.48,2718.67,3.56519];
	_this setVectorDirAndUp [[0.445792,0.895137,0],[0,0,1]];
	RPG_lu_npc_amnidas = _this;
	_this setVehicleVarName "RPG_lu_npc_amnidas";
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Amnidas";;
	_this setface "WhiteHead_09";;
	_this setpitch 1.02;;
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent10 disableAI 'PATH';

isNil 
{
	if !(isnull _agent10) then 
	{
		this = _agent10;
		[this, ["negotiator"]] call RPG_fnc_registerSkillTeacher; [this, ["They call me Amnidas. I sold carpets in Athens for thirty years, and nobody ever paid the first price or left unhappy. Here I trade fish for onions. I can teach you how to talk about money. It costs something, of course."]] call RPG_fnc_npcIntroduction; [this, "Negotiator"] call RPG_fnc_npcMarkerTitle;;
	};
};

private _agent11 = objNull;
if (_layerRoot) then 
{
	_agent11 = createAgent ['I_G_officer_F', [2405,982.8,3.8147e-06], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent11;
	_this = _agent11;
	_this setPosWorld [2405,982.85,26.6799];
	_this setVectorDirAndUp [[0,1,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, true] remoteExec ['setCaptive', _this];
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Kouris Maras";;
	_this setface "GreekHead_A3_03";;
	_this setspeaker "Male04GRE";;
	_this setpitch 1;;
	_this setVariable ['M9SD_3DEN_disableAI_TARGET', true];;
	_this setVariable ['M9SD_3DEN_disableAI_AUTOCOMBAT', true];;
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent11 disableAI 'TARGET';
_agent11 disableAI 'AUTOCOMBAT';
_agent11 disableAI 'PATH';

isNil 
{
	if !(isnull _agent11) then 
	{
		this = _agent11;
		[this, ["weapons"]] call RPG_fnc_registerSkillTeacher; [this, ["Kouris Maras. I was a sergeant in the army until the army packed up and left. I stayed. Half the people in this camp had never held a rifle before I got to them, and now they hit what they aim at. Your turn."]] call RPG_fnc_npcIntroduction; [this, "Weapons Training"] call RPG_fnc_npcMarkerTitle;;
	};
};

private _agent12 = objNull;
if (_layerRoot) then 
{
	_agent12 = createAgent ['I_G_Survivor_F', [2445.44,976,-3.8147e-06], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent12;
	_this = _agent12;
	_this setPosWorld [2445.44,976.05,30.6606];
	_this setVectorDirAndUp [[-0.658001,0.752667,-0.0229511],[-0.116705,-0.0718216,0.990566]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, true] remoteExec ['setCaptive', _this];
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Leventis Melidoni";;
	_this setface "GreekHead_A3_06";;
	_this setspeaker "Male04GRE";;
	_this setpitch 1;;
	_this setVariable ['M9SD_3DEN_disableAI_TARGET', true];;
	_this setVariable ['M9SD_3DEN_disableAI_AUTOCOMBAT', true];;
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent12 disableAI 'TARGET';
_agent12 disableAI 'AUTOCOMBAT';
_agent12 disableAI 'PATH';

isNil 
{
	if !(isnull _agent12) then 
	{
		this = _agent12;
		[this, ["explosives"]] call RPG_fnc_registerSkillTeacher; [this, ["Leventis. Don't worry, I still have all ten fingers. I blew up rock in the quarries for fifteen years, and nobody ever got hurt. CSAT took my job, so now I use what I know on them. Want to learn? Rule one: never run."]] call RPG_fnc_npcIntroduction; [this, "Explosives Training"] call RPG_fnc_npcMarkerTitle;;
	};
};

private _agent13 = objNull;
if (_layerRoot) then 
{
	_agent13 = createAgent ['I_G_Soldier_unarmed_F', [2424.23,1132,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent13;
	_this = _agent13;
	_this setPosWorld [2424.23,1132.05,2.54604];
	_this setVectorDirAndUp [[-0.444053,0.895844,0.0167457],[0.0124964,-0.0124955,0.999844]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, true] remoteExec ['setCaptive', _this];
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Alexandros Mastori";;
	_this setface "GreekHead_A3_07";;
	_this setspeaker "Male04GRE";;
	_this setpitch 1;;
	_this setVariable ['M9SD_3DEN_disableAI_TARGET', true];;
	_this setVariable ['M9SD_3DEN_disableAI_AUTOCOMBAT', true];;
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent13 disableAI 'TARGET';
_agent13 disableAI 'AUTOCOMBAT';
_agent13 disableAI 'PATH';

isNil 
{
	if !(isnull _agent13) then 
	{
		this = _agent13;
		[this, ["gear_handgun", "gear_smg", "gear_rifle", "gear_launcherdumb", "gear_attachments"], "Armory"] call RPG_fnc_registerMerchant; [this, ["Alexandros Mastori. I had a fishing boat. Now I go out at night and come back with crates instead of fish. Don't ask where they come from. My brother in Girna says I should lift weights instead. I tell him I lift rocket launchers."]] call RPG_fnc_npcIntroduction;;
	};
};

private _agent14 = objNull;
if (_layerRoot) then 
{
	_agent14 = createAgent ['C_man_polo_4_F', [2070.16,2723.65,0], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent14;
	_this = _agent14;
	_this setPosWorld [2070.16,2723.7,6.03966];
	_this setVectorDirAndUp [[0.803815,-0.594879,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Markos Dimitriadis";;
	_this setface "GreekHead_A3_06";;
	_this setspeaker "Male04GRE";;
	_this setpitch 1;;
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent14 disableAI 'PATH';

isNil 
{
	if !(isnull _agent14) then 
	{
		this = _agent14;
		[this, ["gear_optics", "gear_utility"], "Corner Shop"] call RPG_fnc_registerMerchant; [this, ["Markos Dimitriadis. My mother sold bread and newspapers here. There's no flour now and the news is all bad, so I sell binoculars. At least people can see the trouble coming. Have a look around, everything still works."]] call RPG_fnc_npcIntroduction;;
	};
};

private _agent15 = objNull;
if (_layerRoot) then 
{
	_agent15 = createAgent ['C_man_hunter_1_F', [2043.6,2689.28,0.113], [], 0, 'CAN_COLLIDE'];
	_agents pushBack _agent15;
	_this = _agent15;
	_this setPosWorld [2043.6,2689.33,6.2387];
	_this setVectorDirAndUp [[-0.87033,0.492469,0],[0,0,1]];
	[_this, 0] remoteExec ['setFeatureType', 0, _this];
	_this allowdamage false;;
	_this enablestamina false;;
	_this setVariable ['M9SD_3DEN_replaceWithAgent', true];;
	[_this, false] remoteExec ['allowSprint', _this];
	if (!is3DEN && !isMultiplayer) then {_this setVariable ['ENH_SPR_Tickets', 0]};
	_this setname "Janos Savalas";;
	_this setface "GreekHead_A3_07";;
	_this setspeaker "Male01GRE";;
	_this setpitch 1.01;;
	_this setVariable ['M9SD_3DEN_disableAI_PATH', true];;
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

_agent15 disableAI 'PATH';

isNil 
{
	if !(isnull _agent15) then 
	{
		this = _agent15;
		[this, ["gear_uniform", "gear_vest", "gear_headgear", "gear_backpack"], "Clothing Supplies"] call RPG_fnc_registerMerchant; [this, ["Janos Savalas. If you need a car, see my cousin Argyris. If you need trousers, see me. Manelia will tell you his jackets are better, but his grandfather sewed sails, and it still shows. Come on, try something on."]] call RPG_fnc_npcIntroduction;;
	};
};

_agents;
