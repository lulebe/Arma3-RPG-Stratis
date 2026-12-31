// Returns the mission-relative path of a quest voice file, for dialogueSay.
// Voice files live in quests\<questId>\audio\.
//   ["my_quest", "greeting.ogg"] call RPG_fnc_questAudio
params [["_questId", ""], ["_file", ""]];

format ["quests\%1\audio\%2", _questId, _file]
