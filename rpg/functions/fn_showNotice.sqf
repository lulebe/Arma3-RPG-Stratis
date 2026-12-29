// Client: shows a notice above the status bar for RPG_noticeSeconds. Two fit at once, more wait for their
// turn. They also wait while a window or the map covers them. RPG_fnc_refreshHud draws them.
//   _title, _text : the text may be longer than one line.
//   _icon, _color : picture and its colour; the colour also marks the title.
//   _soundClass   : optional, class in Arma's CfgNotifications whose sound is played, e.g. "TaskSucceeded".
//   ["TRAINING NEEDED", "Rifles", "rpg\ui\images\lock_ca.paa", [0.92, 0.42, 0.34, 1]] call RPG_fnc_showNotice;
params [["_title", ""], ["_text", ""], ["_icon", ""], ["_color", [0.95, 0.68, 0.27, 1]], ["_soundClass", ""]];

if (!hasInterface) exitWith {};
if (isNil "RPG_notices") then {RPG_notices = []};
// The same message can come many times in a row, for example for every shot without training.
if (RPG_notices findIf {(_x select [0, 2]) isEqualTo [_title, _text]} >= 0) exitWith {};

// The last value is the time the notice ends, -1 while it waits.
RPG_notices pushBack [_title, _text, _icon, _color, -1];
private _sound = getText (configFile >> "CfgNotifications" >> _soundClass >> "sound");
if (_sound isNotEqualTo "") then {playSound _sound};
