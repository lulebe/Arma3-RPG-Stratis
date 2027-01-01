// Ambient civilians: people who appear around players, and the small jobs they offer.
// Loaded by rpg\config.sqf. Distances are in metres, times in seconds, chances from 0 to 1.

// --- Number and appearance ---

// false turns ambient civilians off.
RPG_civilianEnabled = true;
// Most ambient civilians on the whole map at the same time.
RPG_civilianMaxCount = 20;
// Wanted civilians per building in spawn range, up to RPG_civilianMaxCount.
RPG_civilianPerBuilding = 0.5;
// Unit classes a civilian is picked from. Classes that are not installed are skipped.
RPG_civilianClasses = [
    "C_man_1", "C_man_polo_1_F", "C_man_polo_2_F", "C_man_polo_3_F",
    "C_man_polo_4_F", "C_man_polo_5_F", "C_man_polo_6_F", "C_man_shorts_1_F",
    "C_man_shorts_2_F", "C_man_hunter_1_F", "C_Man_casual_1_F", "C_Man_casual_2_F",
    "C_Man_casual_3_F", "C_Man_casual_4_F", "C_Man_casual_5_F", "C_Man_casual_6_F",
    "C_Man_casual_7_F_euro", "C_Man_smart_casual_1_F", "C_Man_smart_casual_2_F",
    "C_Man_formal_1_F", "C_Man_formal_2_F", "C_Man_formal_3_F", "C_Man_formal_4_F",
    "C_Man_Fisherman_01_F"
];

// --- Spawning and removal ---

// Eden area markers whose variable name starts with this (lower case) keep civilians out.
RPG_civilianNoSpawnPrefix = "civ_block";
// Time between two passes that remove far civilians and send wanderers onward.
RPG_civilianTickSeconds = 4;
// Time between two spawn passes.
RPG_civilianSpawnTickSeconds = 1;
// Civilians per spawn pass while fewer than half of the wanted number are around; otherwise 1.
RPG_civilianSpawnBurst = 4;
// Farthest a civilian spawns from the outside of a building.
RPG_civilianBuildingDistance = 15;
// Spawning is centred this far ahead of a moving player, in seconds of travel.
RPG_civilianLookAheadSeconds = 8;
// Upper limit of that distance ahead. Keep this at or below RPG_civilianDespawnDistance -
// RPG_civilianSpawnMaxDistance, or civilians ahead are removed when the player brakes.
RPG_civilianLookAheadMaxDistance = 150;
// Civilians never spawn closer to a player than this.
RPG_civilianSpawnMinDistance = 60;
// Closer than this, civilians only spawn where no player can see them.
RPG_civilianSpawnHiddenDistance = 200;
// Buildings within this distance of a player get civilians.
RPG_civilianSpawnMaxDistance = 300;
// Civilians farther than this from every player are removed.
RPG_civilianDespawnDistance = 450;

// --- Behaviour ---

// Chance that a new civilian walks between houses instead of standing still.
RPG_civilianWanderChance = 0.5;
// How far away the next house of a wandering civilian can be.
RPG_civilianWanderRadius = 150;
// Shortest wait of a wandering civilian before the next walk.
RPG_civilianWaitMin = 8;
// Longest wait of a wandering civilian before the next walk.
RPG_civilianWaitMax = 40;

// --- Reputation and jobs ---

// Change of the civilian reputation (-100 to 100) when a player kills a civilian.
RPG_civilianReputationPenalty = -5;
// Civilian reputation gained for each finished job.
RPG_civilianQuestReputation = 5;
// Chance that a standing civilian offers a job.
RPG_civilianQuestChance = 0.2;
// Chance that they tell players about an enemy camp instead: an open quest with "simpleKillQuest"
// in its quest.json. The quest starts, so its task shows the place. Without such a quest they offer a job.
RPG_civilianTipChance = 0.3;
// Kinds of jobs a civilian picks from at random. Remove one to stop it from being offered.
// "car" is only offered to players who can drive.
RPG_civilianQuestTypes = [
    "donate", "message", "bag", "scout",
    "relative", "witness", "dispute", "escort", "medicine", "suitcase", "car"
];
// Money the player gives away in a "donate" job.
RPG_civilianQuestDonateAmount = 50;
// How long the recipient of a "message" job walks away before they are removed.
RPG_civilianLeaveSeconds = 20;
// Reward of each kind of job for every player. Records: [kind, [XP, money]].
RPG_civilianQuestRewards = createHashMapFromArray [
    ["donate", [20, 0]],
    ["message", [20, 50]],
    ["bag", [30, 75]],
    ["scout", [30, 60]],
    ["relative", [60, 200]],
    ["witness", [40, 100]],
    ["dispute", [40, 75]],
    ["escort", [70, 200]],
    ["medicine", [50, 150]],
    ["suitcase", [50, 100]],
    ["car", [40, 125]]
];

// --- People in jobs ---

// Names of the people players look for or talk to. Keep at least three.
RPG_civilianNames = [
    "Nikos", "Yannis", "Kostas", "Petros", "Stelios", "Dimitris", "Spyros", "Manolis",
    "Lefteris", "Vasilis", "Takis", "Pavlos", "Christos", "Andreas", "Fotis", "Thodoris"
];
// Clothes that tell people apart. Records: [class, how others describe it]. Keep at least three of each.
RPG_civilianUniforms = [
    ["U_C_Poloshirt_blue", "a blue polo shirt"],
    ["U_C_Poloshirt_burgundy", "a dark red polo shirt"],
    ["U_C_Poloshirt_salmon", "a pink polo shirt"],
    ["U_C_Poloshirt_stripped", "a striped polo shirt"],
    ["U_C_HunterBody_grn", "green hunting clothes"]
];
RPG_civilianHeadgear = [
    ["H_StrawHat", "a straw hat"],
    ["H_Cap_red", "a red cap"],
    ["H_Cap_blu", "a blue cap"],
    ["H_Hat_brown", "a brown hat"],
    ["H_Hat_grey", "a grey hat"]
];

// --- Job "relative": find someone in another town ---

// The other town, or smaller named place with a few houses, is at least this far away.
RPG_civilianRelativeMinDistance = 500;
// How far from the middle of that town the relative can be.
RPG_civilianTownRadius = 200;
// Radius of the search area on the map. The relative is somewhere inside it, not in its middle.
RPG_civilianSearchRadius = 70;
// What the relative and the civilian who misses him are to each other. It must be true both ways.
RPG_civilianRelations = ["brother", "cousin", "best friend"];
// Why he disappeared. Records: [text, hides]. Who hides offers money if the player keeps quiet.
// %1 is RPG_civilianHushMoney.
RPG_civilianRelativeStories = [
    ["I dropped my phone into the sea three weeks ago. I don't know anyone's number by heart.", false],
    ["I only wanted to stay for a weekend. Then I met a girl, and now her father has me painting his house.", false],
    ["I wanted to go home, but the soldiers on the road took my papers. Without them I don't dare to travel.", false],
    ["I lost all our savings at cards. Take %1 credits and forget that you saw me. Please.", true],
    ["They want me to take over the family's goats. Sixty goats! I'll give you %1 credits if you never found me.", true]
];
// Money for each player for keeping quiet, instead of the normal reward. It earns no goodwill.
RPG_civilianHushMoney = 300;

// --- Job "witness": find out which neighbour did it ---

// Records: [what happened, [what the culprit says, first neighbour, second neighbour], what the civilian
// says when the player is right]. In all texts %1 is the culprit, %2 and %3 are the other two, and %4 is
// what the culprit wears. What they say must give the culprit away.
RPG_civilianCases = [
    [
        "Someone broke one of my windows last night. I haven't told anyone how.",
        [
            "A stone through the kitchen window? That's terrible. I slept all night, I didn't hear a thing.",
            "Last night? I heard glass breaking around midnight, but I didn't look outside.",
            "Your window? That's news to me. I was out fishing until the morning."
        ],
        "%1! Only the one who threw it could know about the stone and the kitchen. Thank you."
    ],
    [
        "My toolbox was stolen yesterday evening.",
        [
            "I was with %2 the whole evening. Ask him, he will tell you.",
            "I played cards with %3 all evening. Just the two of us, until midnight.",
            "%2 won every single game last night. It was only him and me, and I owe him a bottle of wine now."
        ],
        "So %1 wasn't with them at all. I knew it! Thank you."
    ],
    [
        "Someone steals the olives from my trees at night.",
        [
            "Olives? I don't even like olives.",
            "I saw a man climb over the wall with a full sack. It was dark, but he wore %4.",
            "I only heard the dog bark. Ask the others, they sleep less than I do."
        ],
        "%1, in my own olive trees! Thank you."
    ],
    [
        "Someone drove through my fence this morning and didn't even stop.",
        [
            "It can't have been me. I don't have a car, I walk everywhere.",
            "My car has been in the workshop for a week. I asked %1 to lend me his, but he needed it himself.",
            "I was still asleep. I only woke up because %1 started his engine next door."
        ],
        "%1 has no car? He showed it to me last week! Thank you."
    ]
];

// --- Job "dispute": settle a quarrel ---

// Records: [[shouts of %1, shouts of %2], [what %1 tells the player, what %2 tells them], fair solution,
// bad solution]. Only who listened to both can tell the two solutions apart.
RPG_civilianDisputes = [
    [
        [
            ["Turn that thing off!", "Every night! Every single night!"],
            ["It stays on!", "You have no idea what you're talking about!"]
        ],
        [
            "%2's generator roars under my bedroom all night. I have to be on my boat at four in the morning!",
            "My mother's medicine has to stay cold, day and night. Without the generator the fridge is off."
        ],
        "%2 moves the generator to the other side of the house.",
        "%2 only runs the generator during the day."
    ],
    [
        [
            ["Your goat is a monster!", "My best shirt! Look at it!"],
            ["She's only a goat!", "Don't you shout at my goat!"]
        ],
        [
            "%2's goat ate my good shirt off the line. I need it on Saturday, for my daughter's wedding!",
            "She jumps over every fence, no matter how high. I can't pay for a shirt, but my wife is a tailor."
        ],
        "%2's wife sews %1 a new shirt before Saturday.",
        "%2 builds a higher fence."
    ],
    [
        [
            ["Cut down that tree!", "Nothing grows in my garden any more!"],
            ["Nobody touches that tree!", "My grandfather would turn in his grave!"]
        ],
        [
            "%2's fig tree hangs over my wall and takes all the sun from my tomatoes. I live off that garden.",
            "My grandfather planted that tree, so it stays. I don't even eat the figs, the branches are just in my way."
        ],
        "The tree stays, but %2 cuts off the branches over the wall.",
        "%2 cuts down the tree and keeps the wood."
    ]
];
// What a player can pay to end the quarrel.
RPG_civilianDisputePayment = 50;
// Money for each player for taking a side, instead of the normal reward. It earns no goodwill.
RPG_civilianDisputeBribe = 150;

// --- Job "escort": bring someone to safety ---

// [shortest, longest] distance from the civilian who asks to the safe house.
RPG_civilianEscortDistance = [500, 1200];
// The escorted man stops and waits when his leader is farther away than this.
RPG_civilianEscortLoseDistance = 120;
// Chance that armed men attack on the way. There is one more of them than there are players.
RPG_civilianEscortAttackChance = 0.7;
RPG_civilianAttackerClasses = ["O_G_Soldier_F", "O_G_Soldier_lite_F"];

// --- Job "medicine": deliver in time ---

// [shortest, longest] distance to the patient.
RPG_civilianMedicineDistance = [800, 1800];
// The time limit is one minute plus the straight distance at this speed in metres per second.
RPG_civilianMedicineSpeed = 5;

// --- Job "suitcase": search with a metal detector ---

// [shortest, longest] distance to the suitcase.
RPG_civilianSuitcaseDistance = [150, 450];
// How far the detector reaches, and the radius of the search area on the map.
RPG_civilianDetectorRange = 60;
// Money for each player who keeps what is in the suitcase, instead of the normal reward. It earns no goodwill.
RPG_civilianSuitcaseMoney = 250;

// --- Job "car": bring a car home ---

// [shortest, longest] distance to the car.
RPG_civilianCarDistance = [500, 1300];
// How close to the owner the car must be parked.
RPG_civilianCarParkDistance = 35;
RPG_civilianCarClasses = ["C_Hatchback_01_F", "C_Offroad_01_F", "C_SUV_01_F"];

// --- Voice lines ---

// What civilians say during jobs. Records: [id, [text, seconds]].
// The voice file is audio\civilian\<id>.ogg and is skipped while it does not exist.
// Lines in RPG_civilianUnvoicedLines below are text only and never play a file.
// Seconds -1 derives the time from the text length; set the file's length if the next line comes too early.
// %1 is RPG_civilianQuestDonateAmount (record offer_donate again if you change it).
RPG_civilianVoiceLines = createHashMapFromArray [
    ["offer_donate", ["A neighbour is in trouble and could use %1 credits.", -1]],
    ["offer_message", ["Please take a short message to someone near the marked area.", -1]],
    ["offer_bag", ["I dropped a bag near one of the houses. Find it and bring it back.", -1]],
    ["offer_scout", ["Could you check a nearby location and tell me if it looks safe?", -1]],
    ["offer_relative", ["Someone close to me moved away, and I haven't heard from him in weeks. Could you look for him?", -1]],
    ["offer_witness", ["Something happened here, and my neighbours go quiet when I ask. Would they talk to you?", -1]],
    ["offer_dispute", ["Two of my neighbours have been shouting at each other all day. Could you please make it stop?", -1]],
    ["offer_escort", ["My cousin is hiding from some armed men. Could you bring him to a safe place?", -1]],
    ["offer_medicine", ["My uncle is out of his medicine, and he needs it fast. Can you take it to him?", -1]],
    ["offer_suitcase", ["My grandfather buried a suitcase out there. I still have his metal detector. Could you look for it?", -1]],
    ["offer_car", ["I had too much ouzo last night and left my car by the road. Could you bring it home?", -1]],
    // One of the lines that start with "tip_" is picked at random (RPG_civilianTipChance). They must fit every such quest.
    ["tip_camp", ["I heard about some enemy camp. Here, I'll mark it on your map.", -1]],
    ["tip_shots", ["My cousin heard shots from over there. Nobody from around here goes near that place any more.", -1]],
    ["tip_detour", ["I take the long way round these days. There are armed men on the short one. Look, right here.", -1]],
    ["tip_shepherd", ["A shepherd I know ran into men with guns. They told him to forget what he saw. He didn't.", -1]],
    ["tip_strangers", ["You look like you can handle yourself. There's a bunch of armed strangers out there. Somebody should chase them off.", -1]],
    ["tip_quiet", ["You didn't hear this from me, but I know where some of them are hiding out.", -1]],
    ["status_donate", ["Anything you can spare helps. %1 credits would be enough.", -1]],
    ["status_message", ["The person you need to find is near the marked location.", -1]],
    ["status_bag_search", ["Look near the nearby houses and return the bag.", -1]],
    ["status_bag_return", ["Please bring the bag back to me.", -1]],
    ["status_scout", ["Check the marked location and confirm whether it is safe.", -1]],
    ["message_delivered", ["I got your message. I'll pass it along at once.", -1]],
    ["bag_done", ["That is the bag. Thank you for finding it.", -1]],
    ["scout_done", ["So you've checked it. Good to know.", -1]],
    ["status_relative", ["Look around there and watch for his clothes. He has to be there somewhere.", -1]],
    ["status_witness", ["Talk to all three of them, then tell me who it was.", -1]],
    ["status_dispute", ["Can't you hear them? Listen to both of them, maybe then they calm down.", -1]],
    ["status_escort", ["Please get my cousin out of here before they find him.", -1]],
    ["status_medicine", ["Why are you still here? He needs that medicine!", -1]],
    ["status_suitcase", ["The detector beeps faster the closer you get.", -1]],
    ["status_car", ["My car is still out there. The key is in it.", -1]],
    ["relative_call", ["You're right. I'll call him today. Thank you for coming all the way.", -1]],
    ["relative_hide", ["Thank you. You're a real friend. Here is your money.", -1]],
    ["witness_wrong", ["I asked him, and it wasn't him. Now the whole street is angry with me. Just leave it.", -1]],
    ["dispute_fair", ["Hm. Yes, I can live with that.", -1]],
    ["dispute_fair_other", ["Fine. We could have thought of that ourselves.", -1]],
    ["dispute_unfair", ["Did you even listen to us? That helps nobody. Stay out of it!", -1]],
    ["dispute_won", ["Ha! I knew it. Here, take this for your trouble.", -1]],
    ["dispute_lost", ["Unbelievable. You don't understand anything.", -1]],
    ["dispute_paid", ["Well, if you put it that way. Let's forget about it.", -1]],
    ["escort_follow", ["All right, I'm right behind you.", -1]],
    ["escort_wait", ["I'll wait here. Don't be long.", -1]],
    ["escort_attack", ["They've found us! Watch out!", -1]],
    ["escort_no_seat", ["There's no seat left for me in there.", -1]],
    ["escort_done", ["We made it. I'm safe here. Thank you!", -1]],
    ["medicine_done", ["My medicine! That was just in time. Thank you.", -1]],
    ["medicine_late", ["You took your time. But I'm still breathing, so thank you.", -1]],
    ["suitcase_give", ["Grandfather's letters! You can't imagine what they mean to me.", -1]],
    ["suitcase_keep", ["Nothing at all? Maybe he only made up that story.", -1]],
    ["car_done", ["There she is, and not a scratch on her! Thank you.", -1]],
    ["car_damaged", ["What have you done to my car? I'll only pay you half.", -1]],
    ["cancel", ["The errand is canceled.", -1]],
    ["fail_money", ["You do not have enough credits to help.", -1]],
    ["fail_location", ["Oh, never mind. I'll manage somehow.", -1]],
    ["fail_person", ["Oh, never mind. I'll manage somehow.", -1]]
];
RPG_civilianUnvoicedLines = ["cancel", "fail_money", "fail_location", "fail_person"];
