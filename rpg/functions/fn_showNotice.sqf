// Client: shows a notice above the status bar for RPG_noticeSeconds. Two fit at once, more wait for their
// turn. They also wait while a window or the map covers them. RPG_fnc_refreshHud draws them.
//   _title, _text : the text may be longer than one line.
//   _icon, _color : picture and its colour; the colour also marks the title.
//   _soundClass   : optional, sound played when the notice appears: a class in Arma's CfgNotifications,
//                   e.g. "TaskSucceeded", or in the CfgSounds of description.ext.
//   ["TRAINING NEEDED", "Rifles", "rpg\ui\images\lock_ca.paa", [0.92, 0.42, 0.34, 1]] call RPG_fnc_showNotice;
params [["_title", ""], ["_text", ""], ["_icon", ""], ["_color", [0.95, 0.68, 0.27, 1]], ["_soundClass", ""]];

if (!hasInterface) exitWith {};
if (isNil "RPG_notices") then {RPG_notices = []};
// The same message can come many times in a row, for example for every shot without training.
if (RPG_notices findIf {(_x select [0, 2]) isEqualTo [_title, _text]} >= 0) exitWith {};

private _notification = configFile >> "CfgNotifications" >> _soundClass;
private _sound = if (isClass _notification) then {getText (_notification >> "sound")} else {_soundClass};
// The fifth value is the time the notice ends, -1 while it waits.
RPG_notices pushBack [_title, _text, _icon, _color, -1, _sound];
