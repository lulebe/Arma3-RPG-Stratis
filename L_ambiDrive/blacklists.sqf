// Marker areas where no civilians should be spawned in or drive to. They may still drive through.
// Example: L_ambiDrive_blackList = ["MARKER1","MARKER2"];
// Filled by RPG_fnc_initCivilians from the Eden markers named civ_block...
L_ambiDrive_blackList = RPG_civilianNoSpawnMarkers;

// Units the script will ignore
// Example: L_ambiDrive_blackList_players = [MyUnit1,MyUnit2];
L_ambiDrive_blacklist_players = [];