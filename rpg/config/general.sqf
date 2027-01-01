// General settings: interactions, dialogue, saving, levels, quest and world layers and vehicle spawn points.
// Loaded by rpg\config.sqf. Distances are in metres, times in seconds.

// --- Interactions ---

// How close a player must be to use an interaction or buy from a merchant.
RPG_interactDistance = 3;
// How long the interaction key is held, unless an option sets its own time.
RPG_interactHoldSeconds = 0.25;
// Colour [red, green, blue] of the floating sphere above things a player can interact with.
RPG_interactionMarkerColor = [1, 0.8, 0.1];
// Colour of that sphere above merchants and teachers who have nothing new to say, only goods or training.
RPG_serviceMarkerColor = [0.7, 0.2, 1];
// Dialogue topics for goods and training. They come last in the menu and do not count as something new to say.
RPG_serviceTopicIds = ["merchant:vehicles", "merchant:gear", "train"];

// --- Dialogue ---

// Text of the standard option that ends a conversation.
RPG_dialogueEndLabel = "Goodbye";
// Shortest time a spoken line stays on screen, unless the line sets its own duration.
RPG_dialogueMinSeconds = 2;
// Reading time per character. Lines longer than the minimum above stay for this long.
RPG_dialogueSecondsPerCharacter = 0.06;
// How fast an NPC turns to the player who talks to them, in degrees per second.
RPG_dialogueTurnSpeed = 150;
// How far that player must walk away before the NPC turns back to their old direction.
RPG_dialogueTurnBackDistance = 5;
// Animations an unarmed NPC who stands still picks from at random while talking. Others that exist:
// "Acts_Ambient_Disagreeing", "Acts_Ambient_Dismissing", "Acts_Ambient_Aggressive".
RPG_talkAnimations = [
    "Acts_CivilTalking_1", "Acts_CivilTalking_2", "Acts_StandingSpeakingUnarmed"
];
// Gestures of the upper body (names of Arma actions) for NPCs who are armed, kneel or walk.
RPG_talkGestures = ["GestureNod", "GestureYes", "GesturePoint"];
// [shortest, longest] time from the start of one to the start of the next. Animations always play to
// their end while the line lasts.
RPG_talkGesturePause = [3, 6];
// How close a player must be to read and hear people who just talk in passing, like beggars.
RPG_ambientDialogueDistance = 20;
// [shortest, longest] silence between two such lines of the same person.
RPG_ambientDialoguePause = [15, 40];

// --- Greetings of merchants and teachers ---

// What an NPC says first when a player can only buy or learn something from them. One line is picked at
// random each time. Records: [id, text]. The voice files are audio\greetings\voice<number>\<id>.ogg
// and are skipped while they do not exist.
RPG_greetingLines = [
    ["need", "Hey, what do you need?"],
    ["do_for_you", "Hi there. What can I do for you?"],
    ["looking_for", "Good to see you. What are you looking for?"],
    ["what_will_it_be", "Alright, what'll it be today?"],
    ["right_place", "You've come to the right place. How can I help?"]
];
// How many voices the lines are recorded in: folders voice1, voice2, ...
RPG_greetingVoiceCount = 4;
// Which voice an NPC has, by the name shown in the dialogue. An NPC who is not listed gets a voice
// derived from the name, so it also stays the same.
RPG_greetingVoices = createHashMapFromArray [
    ["Victor", 1],
    ["Orestis Gikas", 1],
    ["Sotiris Manelia", 2],
    ["Argyris Savalas", 2],
    ["Evangelos Mylonaki", 3],
    ["Gekas Lara", 3],
    ["Carlo", 3],
    ["Thanos Tavoularis", 4],
    ["Harvey Johnson", 4]
];

// --- Map markers of merchants and teachers ---

// A merchant or teacher appears on the map of all players after the first talk with any player.
// The text is set on the NPC with RPG_fnc_npcMarkerTitle.
// Marker type and colour (class names of CfgMarkers and CfgMarkerColors).
RPG_npcMarkerType = "mil_dot";
RPG_npcMarkerColor = "ColorWhite";

// --- Saving ---

// Version of the save format. A save with another version is not loaded, so raise this only when
// the saved data itself changes.
RPG_stateSchemaVersion = 10;
// Wait between a change and the save, so that several quick changes are saved together.
RPG_saveDebounceSeconds = 2;
// Time between two checks of what each player carries. Changed gear is saved with the campaign. A quit,
// a crash or a death can lose the changes since the last check. Keep it below RPG_downedDurationSeconds.
RPG_gearCheckSeconds = 10;

// --- Levels ---

// XP needed for each level. Every level gives one skill point.
RPG_xpPerLevel = 1000;

// --- Notices ---

// How long a notice above the status bar stays on screen, like a level-up.
RPG_noticeSeconds = 5;

// How long the large banner stays on screen for a quest that starts or ends, and for an objective.
RPG_questBannerSeconds = 6;
RPG_objectiveBannerSeconds = 4;

// Time before the next notice sound, so that the sounds of the banners and the notices do not play over each other.
// The level-up sound is the longest, 1.6 s.
RPG_hudSoundSeconds = 1.6;

// --- Quest layers (server) ---

// Time between the end of a quest and the removal of its layers.
RPG_questCleanupDelay = 30;

// --- World layers of quests (server) ---

// Spawn sets with "world": true exist without an active quest. Their Eden trigger alone decides
// when they spawn.

// Time between two checks of all world layers. The same loop turns on dynamic
// simulation and steers hunting enemies.
RPG_worldTickSeconds = 2;
// A layer is removed when its trigger is inactive and every player is this far outside its area
// and this far from any of its living enemies.
RPG_worldDespawnMargin = 100;

// --- Vehicle spawn points (server) ---

// Time between two checks of all vehicle spawn points.
RPG_vehicleSpawnTickSeconds = 60;
// Any vehicle within this distance of a spawn point blocks it, and an empty vehicle farther away is removed.
RPG_vehicleSpawnRadius = 7;
// No vehicle is removed while a player is closer than this.
RPG_vehicleKeepDistance = 100;
