// Returns the standard "end the dialogue" option for RPG_fnc_dialogueAsk. Add it to
// any option list (topic menu, skill list, your own questions). Picking it ends the
// dialogue and makes dialogueAsk return "". The label is RPG_dialogueEndLabel.
//   _options pushBack ([] call RPG_fnc_dialogueEndOption);
["__end", RPG_dialogueEndLabel]
