// Returns the mission-relative path of a quest voice file, for dialogueSay.
// Voice files live in quests\<questId>\audio\ and are copied by the build.
//   ["my_quest", "greeting.ogg"] call RPG_fnc_questAudio
params [["_questId", "", [""]], ["_file", "", [""]]];

format ["rpg\generated\audio\%1\%2", _questId, _file]
