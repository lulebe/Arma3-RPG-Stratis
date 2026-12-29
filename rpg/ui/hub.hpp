// The Campaign Hub dialog. The measures and the shared look are in base.hpp.
//
// Every page has its own idc range, listed in RPG_fnc_refreshRpgMenu, which shows and hides the pages.
// A control of a page therefore needs an idc in that range, even if no script changes it.

// One entry of the page menu: background, selection bar, icon and label. The button lies above them.
#define HUB_NAV(NAME,IDC,IDCBAR,IDCICON,IDCLABEL,Y,ICON,LABEL) \
    class NAME##Back: RPG_RscText { idc = IDC; HUB_BOX(3,Y,29,12.25); }; \
    class NAME##Bar: RPG_RscText { idc = IDCBAR; HUB_BOX(3,Y,0.9,12.25); colorBackground[] = {0.95, 0.68, 0.27, 1}; }; \
    class NAME##Icon: RPG_RscPicture { idc = IDCICON; HUB_BOX(5.7,Y + 3.125,6,6); text = ICON; }; \
    class NAME##Label: RPG_HubTitle { idc = IDCLABEL; HUB_BOX(12.2,Y,19.5,12.25); sizeEx = HUB_H(3.7); text = LABEL; }

#define HUB_NAV_BUTTON(NAME,IDC,Y,ACTION) \
    class NAME: RPG_HubNavButton { idc = IDC; HUB_BOX(3,Y,29,12.25); action = ACTION; }

// One number card at the top of the overview and character pages.
#define HUB_STAT(NAME,IDC,IDCSHEEN,IDCICON,IDCLABEL,IDCVALUE,X,W,ICON,LABEL,RED,GREEN,BLUE) \
    HUB_PANEL(NAME,IDC,IDCSHEEN,X,19.5,W,16); \
    class NAME##Icon: RPG_RscPicture { idc = IDCICON; HUB_BOX(X + 1.5,21.2,6.5,6.5); colorText[] = {RED, GREEN, BLUE, 1}; text = ICON; }; \
    class NAME##Value: RPG_HubTitle { idc = IDCVALUE; style = 2; HUB_BOX(X + 8,20.7,W - 8.5,7.5); sizeEx = HUB_H(5.8); colorText[] = {0.98, 0.96, 0.83, 1}; text = "--"; }; \
    class NAME##Label: RPG_HubTitle { idc = IDCLABEL; style = 2; HUB_BOX(X,29.2,W,5); sizeEx = HUB_H(3.4); colorText[] = {RED, GREEN, BLUE, 1}; text = LABEL; }

// One skill on the overview: icon, name, and one mark per rank.
#define HUB_SKILL(NAME,IDC,IDCICON,IDCNAME,IDCRANK,X,Y) \
    class NAME: RPG_HubPanel { idc = IDC; HUB_BOX(X,Y,18.85,11.8); }; \
    class NAME##Icon: RPG_RscPicture { idc = IDCICON; HUB_BOX(X + 0.9,Y + 0.7,7,7); }; \
    class NAME##Name: RPG_HubText { idc = IDCNAME; style = 2; HUB_BOX(X,Y + 7.7,18.85,3.9); sizeEx = HUB_H(3.1); }; \
    class NAME##Rank: RPG_HubInfo { idc = IDCRANK; HUB_BOX(X + 8.2,Y + 3.4,10.6,2.4); size = HUB_H(1.5); }

// Lists of the overview: a click opens the page with the details, so a row never looks selected.
class RPG_HubOverviewList: RPG_HubList
{
    rowHeight = HUB_H(4.8);
    colorSelectBackground[] = {0, 0, 0, 0};
    colorSelectBackground2[] = {0, 0, 0, 0};
};

class RPG_Hub
{
    idd = 8450;
    movingEnable = 0;
    enableSimulation = 1;
    onLoad = "uiNamespace setVariable ['RPG_display', _this select 0]; ['overview'] call RPG_fnc_setRpgPage;";
    onUnload = "uiNamespace setVariable ['RPG_display', displayNull];";

    // Everything that cannot be clicked. Arma raises a clicked control above the others, but never above
    // a list or button from here.
    class controlsBackground
    {
        HUB_WINDOW("rpg\ui\images\banner_co.paa");
        class PageIcon: RPG_RscPicture { idc = 8460; HUB_BOX(6.2,7.75,5,5); colorText[] = {0.95, 0.68, 0.27, 1}; };
        class PageTitle: RPG_HubTitle { idc = 8461; HUB_BOX(12.2,6.75,70,7); sizeEx = HUB_H(6.8); colorText[] = {0.98, 0.96, 0.83, 1}; };

        // --- Page menu ---
        class NavPanel: RPG_RscText { HUB_BOX(3,18,29,79); colorBackground[] = {0.02, 0.035, 0.035, 0.6}; };
        HUB_NAV(NavOverview,8410,8420,8430,8440,18,"rpg\ui\images\page_overview_ca.paa","OVERVIEW");
        HUB_NAV(NavQuests,8411,8421,8431,8441,31.35,"rpg\ui\images\page_quests_ca.paa","OPERATIONS");
        HUB_NAV(NavCharacter,8412,8422,8432,8442,44.7,"rpg\ui\images\page_character_ca.paa","CHARACTER");
        HUB_NAV(NavFactions,8413,8423,8433,8443,58.05,"rpg\ui\images\page_factions_ca.paa","FACTIONS");
        HUB_NAV(NavJournal,8414,8424,8434,8444,71.4,"rpg\ui\images\page_journal_ca.paa","JOURNAL");
        HUB_NAV(NavMoney,8415,8425,8435,8445,84.75,"rpg\ui\images\page_money_ca.paa","MONEY");

        // --- Level and numbers: overview and character pages (8500-8529) ---
        HUB_PANEL(StatLevel,8500,8501,34,19.5,48,16);
        class LevelIcon: RPG_RscPicture { idc = 8502; HUB_BOX(35.5,20.5,14,14); colorText[] = {0.95, 0.68, 0.27, 1}; text = "rpg\ui\images\level_ca.paa"; };
        class LevelValue: RPG_HubTitle { idc = 8503; style = 2; HUB_BOX(35.5,22.8,14,8.5); sizeEx = HUB_H(7.5); colorText[] = {0.98, 0.96, 0.83, 1}; text = "--"; };
        class PlayerName: RPG_HubTitle { idc = 8504; HUB_BOX(50.5,20.2,31,5.4); sizeEx = HUB_H(4.2); colorText[] = {0.98, 0.96, 0.83, 1}; };
        class XpTrack: RPG_RscText { idc = 8505; HUB_BOX(51.5,26.2,29,3); colorBackground[] = {0, 0, 0, 0.55}; };
        class XpBar: RPG_HubBar { idc = 8506; HUB_BOX(51.5,26.2,29,3); };
        class XpTotal: RPG_HubText { idc = 8507; HUB_BOX(50.5,29.8,15,4.4); colorText[] = {0.95, 0.68, 0.27, 1}; };
        class XpNext: RPG_HubText { idc = 8508; style = 1; HUB_BOX(60,29.8,21.5,4.4); colorText[] = {0.68, 0.75, 0.7, 1}; };
        HUB_STAT(StatMoney,8509,8510,8511,8512,8513,83.5,28,"rpg\ui\images\page_money_ca.paa","CREDITS",0.98,0.78,0.38);
        HUB_STAT(StatPoints,8514,8515,8516,8517,8518,113,20,"rpg\ui\images\points_ca.paa","SKILL POINTS",0.8,0.62,0.95);
        HUB_STAT(StatProgress,8519,8520,8521,8522,8523,134.5,20.5,"rpg\ui\images\progress_ca.paa","CAMPAIGN",0.52,0.84,0.6);

        // --- Overview (8530-8559, skills 8100-8179) ---
        HUB_PANEL(OverviewSkills,8530,8531,34,37,121,31);
        class OverviewSkillsTitle: RPG_HubTitle { idc = 8532; HUB_BOX(34.5,37.5,50,4.6); text = "SKILLS"; };
        class OverviewSkillsCount: RPG_HubText { idc = 8533; style = 1; HUB_BOX(94,37.5,60.5,4.6); colorText[] = {0.68, 0.75, 0.7, 1}; };
        HUB_SKILL(Skill0,8100,8120,8140,8160,35.2,42.4);
        HUB_SKILL(Skill1,8101,8121,8141,8161,55.15,42.4);
        HUB_SKILL(Skill2,8102,8122,8142,8162,75.1,42.4);
        HUB_SKILL(Skill3,8103,8123,8143,8163,95.05,42.4);
        HUB_SKILL(Skill4,8104,8124,8144,8164,115,42.4);
        HUB_SKILL(Skill5,8105,8125,8145,8165,134.95,42.4);
        HUB_SKILL(Skill6,8106,8126,8146,8166,35.2,55.2);
        HUB_SKILL(Skill7,8107,8127,8147,8167,55.15,55.2);
        HUB_SKILL(Skill8,8108,8128,8148,8168,75.1,55.2);
        HUB_SKILL(Skill9,8109,8129,8149,8169,95.05,55.2);
        HUB_SKILL(Skill10,8110,8130,8150,8170,115,55.2);
        HUB_SKILL(Skill11,8111,8131,8151,8171,134.95,55.2);
        HUB_PANEL(OverviewQuests,8534,8535,34,69.5,46,25.5);
        class OverviewQuestsTitle: RPG_HubTitle { idc = 8536; HUB_BOX(34.5,70,45,4.6); text = "OPERATIONS"; };
        HUB_PANEL(OverviewTasks,8537,8538,81.5,69.5,40,25.5);
        class OverviewTasksTitle: RPG_HubTitle { idc = 8539; HUB_BOX(82,70,39,4.6); text = "OBJECTIVES"; };
        HUB_PANEL(OverviewWorld,8540,8541,123,69.5,32,25.5);
        class OverviewWorldTitle: RPG_HubTitle { idc = 8542; HUB_BOX(123.5,70,31,4.6); text = "WORLD"; };

        // --- Operations (8600-8629) ---
        HUB_PANEL(QuestListPanel,8600,8601,34,19.5,48,75.5);
        class QuestListTitle: RPG_HubTitle { idc = 8602; HUB_BOX(34.5,20,47,4.6); text = "OPERATIONS"; };
        HUB_PANEL(QuestDetailPanel,8603,8604,83.5,19.5,71.5,75.5);
        class QuestIcon: RPG_RscPicture { idc = 8605; HUB_BOX(85.5,21.5,10,10); };
        class QuestName: RPG_HubInfo { idc = 8606; HUB_BOX(97.5,21,56.5,13.5); };
        class QuestObjectivesTitle: RPG_HubTitle { idc = 8608; HUB_BOX(84.5,62.5,69,4.6); text = "OBJECTIVES"; };

        // --- Character (8630-8659) ---
        HUB_PANEL(SkillListPanel,8630,8631,34,37,48,58);
        class SkillListTitle: RPG_HubTitle { idc = 8632; HUB_BOX(34.5,37.5,47,4.6); text = "SKILLS"; };
        HUB_PANEL(SkillDetailPanel,8633,8634,83.5,37,71.5,58);
        class SkillArt: RPG_RscPicture { idc = 8635; HUB_BOX(115,54,40,40); colorText[] = {1, 1, 1, 0.045}; };
        class SkillIcon: RPG_RscPicture { idc = 8636; HUB_BOX(86,39.5,15,15); };
        class SkillName: RPG_HubTitle { idc = 8637; HUB_BOX(103,39.3,51.5,6.4); sizeEx = HUB_H(5.6); colorText[] = {0.98, 0.96, 0.83, 1}; };
        class SkillRank: RPG_HubText { idc = 8638; HUB_BOX(103,50.3,51.5,4.4); colorText[] = {0.68, 0.75, 0.7, 1}; };

        // --- Factions (8660-8689) ---
        HUB_PANEL(FactionListPanel,8660,8661,34,19.5,48,75.5);
        class FactionListTitle: RPG_HubTitle { idc = 8662; HUB_BOX(34.5,20,47,4.6); text = "FACTIONS"; };
        HUB_PANEL(FactionDetailPanel,8663,8664,83.5,19.5,71.5,75.5);
        class FactionArt: RPG_RscPicture { idc = 8665; HUB_BOX(107,47,46,46); colorText[] = {1, 1, 1, 0.045}; text = "rpg\ui\images\page_factions_ca.paa"; };
        class FactionIcon: RPG_RscPicture { idc = 8666; HUB_BOX(86,22,13,13); text = "rpg\ui\images\page_factions_ca.paa"; };
        class FactionName: RPG_HubTitle { idc = 8667; HUB_BOX(101,22,53.5,6.4); sizeEx = HUB_H(5.6); colorText[] = {0.98, 0.96, 0.83, 1}; };
        class FactionStanding: RPG_HubTitle { idc = 8668; HUB_BOX(101,29,53.5,5); sizeEx = HUB_H(4.4); };
        class FactionTrack: RPG_RscText { idc = 8669; HUB_BOX(86,39,66.5,3.4); colorBackground[] = {0, 0, 0, 0.55}; };
        class FactionBar: RPG_HubBar { idc = 8670; HUB_BOX(86,39,66.5,3.4); };
        class FactionBarMiddle: RPG_RscText { idc = 8671; HUB_BOX(119.05,38.2,0.4,5); colorBackground[] = {0.98, 0.96, 0.83, 1}; };
        class FactionHostile: RPG_HubText { idc = 8672; HUB_BOX(85,43.2,25,4.2); colorText[] = {0.68, 0.75, 0.7, 1}; text = "HOSTILE"; };
        class FactionNeutral: FactionHostile { idc = 8673; style = 2; HUB_BOX(106.75,43.2,25,4.2); text = "NEUTRAL"; };
        class FactionAllied: FactionHostile { idc = 8674; style = 1; HUB_BOX(128.5,43.2,25,4.2); text = "ALLIED"; };

        // --- Journal (8690-8719) ---
        HUB_PANEL(JournalListPanel,8690,8691,34,19.5,48,75.5);
        class JournalListTitle: RPG_HubTitle { idc = 8692; HUB_BOX(34.5,20,47,4.6); text = "FIELD NOTES"; };
        HUB_PANEL(JournalDetailPanel,8693,8694,83.5,19.5,71.5,75.5);
        class JournalArt: RPG_RscPicture { idc = 8695; HUB_BOX(107,47,46,46); colorText[] = {1, 1, 1, 0.045}; text = "rpg\ui\images\page_journal_ca.paa"; };
        class JournalIcon: RPG_RscPicture { idc = 8696; HUB_BOX(86,22,9,9); colorText[] = {0.95, 0.68, 0.27, 1}; text = "rpg\ui\images\page_journal_ca.paa"; };
        class JournalName: RPG_HubInfo { idc = 8697; HUB_BOX(97,22,57,10.8); };

        // --- Money (8720-8749) ---
        HUB_PANEL(MoneyListPanel,8720,8721,34,19.5,48,75.5);
        class MoneyListTitle: RPG_HubTitle { idc = 8722; HUB_BOX(34.5,20,47,4.6); text = "PLAYERS"; };
        HUB_PANEL(MoneyDetailPanel,8723,8724,83.5,19.5,71.5,75.5);
        class MoneyArt: RPG_RscPicture { idc = 8725; HUB_BOX(107,47,46,46); colorText[] = {1, 1, 1, 0.045}; text = "rpg\ui\images\page_money_ca.paa"; };
        class MoneyIcon: RPG_RscPicture { idc = 8726; HUB_BOX(86,22,13,13); colorText[] = {0.98, 0.78, 0.38, 1}; text = "rpg\ui\images\page_money_ca.paa"; };
        class MoneyBalanceTitle: RPG_HubTitle { idc = 8727; HUB_BOX(101,21.5,53,4.6); text = "YOU HAVE"; };
        class MoneyBalance: RPG_HubTitle { idc = 8728; HUB_BOX(101,26.4,53,8.4); sizeEx = HUB_H(7.4); colorText[] = {0.98, 0.78, 0.38, 1}; };
        class MoneySendTitle: RPG_HubTitle { idc = 8729; HUB_BOX(85,40,69,4.6); text = "SEND MONEY TO"; };
        class MoneyRecipient: RPG_HubTitle { idc = 8730; HUB_BOX(85,44.8,69,6); sizeEx = HUB_H(5); colorText[] = {0.98, 0.96, 0.83, 1}; };
        class MoneyAmountTitle: RPG_HubTitle { idc = 8731; HUB_BOX(85,53,69,4.6); text = "AMOUNT"; };
    };

    class controls
    {
        HUB_NAV_BUTTON(OverviewButton,8450,18,"['overview'] call RPG_fnc_setRpgPage;");
        HUB_NAV_BUTTON(QuestsButton,8451,31.35,"['quests'] call RPG_fnc_setRpgPage;");
        HUB_NAV_BUTTON(CharacterButton,8452,44.7,"['character'] call RPG_fnc_setRpgPage;");
        HUB_NAV_BUTTON(FactionsButton,8453,58.05,"['factions'] call RPG_fnc_setRpgPage;");
        HUB_NAV_BUTTON(JournalButton,8454,71.4,"['journal'] call RPG_fnc_setRpgPage;");
        HUB_NAV_BUTTON(MoneyButton,8455,84.75,"['money'] call RPG_fnc_setRpgPage;");
        HUB_CLOSE_BUTTON(8456,150,7.75);

        // --- Overview ---
        class OverviewQuestList: RPG_HubOverviewList
        {
            idc = 8550;
            HUB_BOX(35.2,75,44.3,19.4);
            onLBSelChanged = "params ['_list', '_row']; private _questId = _list lbData _row; if (_questId != '') then {RPG_selectedQuestId = _questId; ['quests'] call RPG_fnc_setRpgPage};";
        };
        class OverviewTaskList: RPG_HubOverviewList
        {
            idc = 8551;
            HUB_BOX(82.7,75,38.3,19.4);
            onLBSelChanged = "params ['_list', '_row']; if ((_list lbData _row) != '') then {['quests'] call RPG_fnc_setRpgPage};";
        };
        // The data of a row is the page it opens.
        class OverviewWorldList: RPG_HubOverviewList
        {
            idc = 8552;
            HUB_BOX(124.2,75,30.3,19.4);
            onLBSelChanged = "params ['_list', '_row']; private _page = _list lbData _row; if (_page != '') then {[_page] call RPG_fnc_setRpgPage};";
        };

        // --- Operations ---
        class QuestList: RPG_HubList
        {
            idc = 8620;
            HUB_BOX(34.5,25.5,47,69);
            onLBSelChanged = "['quest', _this] call RPG_fnc_selectRpgRecord;";
        };
        class QuestMetadata: RPG_HubInfo { idc = 8621; HUB_BOX(85.5,34.6,68,8.4); };
        class QuestBriefing: RPG_HubInfo { idc = 8622; HUB_BOX(85.5,43.5,68,18.5); };
        class QuestObjectives: RPG_HubList
        {
            idc = 8623;
            HUB_BOX(84.5,67.5,69.5,18.4);
            rowHeight = HUB_H(4.6);
            onLBSelChanged = "['task', _this] call RPG_fnc_selectRpgRecord;";
        };
        class QuestCancelButton: RPG_HubButton
        {
            idc = 8624;
            HUB_BOX(85,87.2,68.5,6.5);
            colorBackground[] = {0.42, 0.19, 0.16, 1};
            colorBackgroundActive[] = {0.58, 0.25, 0.2, 1};
            colorFocused[] = {0.5, 0.22, 0.18, 1};
            text = "CANCEL OPERATION";
            action = "[] call RPG_fnc_cancelActiveQuestFromHub;";
        };

        // --- Character ---
        class SkillList: RPG_HubList
        {
            idc = 8650;
            HUB_BOX(34.5,42.5,47,52);
            rowHeight = HUB_H(4.7);
            onLBSelChanged = "['skill', _this] call RPG_fnc_selectRpgRecord;";
        };
        class SkillPips: RPG_HubInfo { idc = 8651; HUB_BOX(103.5,46.2,51,4.4); size = HUB_H(3.4); };
        class SkillInfo: RPG_HubInfo { idc = 8652; HUB_BOX(85.5,58,67.5,36); size = HUB_H(4); };

        // --- Factions ---
        class FactionList: RPG_HubList
        {
            idc = 8680;
            HUB_BOX(34.5,25.5,47,69);
            onLBSelChanged = "['faction', _this] call RPG_fnc_selectRpgRecord;";
        };
        class FactionInfo: RPG_HubInfo { idc = 8681; HUB_BOX(85.5,50,67.5,44); size = HUB_H(4); };

        // --- Journal ---
        class JournalList: RPG_HubList
        {
            idc = 8710;
            HUB_BOX(34.5,25.5,47,69);
            onLBSelChanged = "['journal', _this] call RPG_fnc_selectRpgRecord;";
        };
        class JournalInfo: RPG_HubInfo { idc = 8711; HUB_BOX(85.5,34,67.5,60); size = HUB_H(4); };

        // --- Money ---
        class MoneyPlayers: RPG_HubList
        {
            idc = 8740;
            HUB_BOX(34.5,25.5,47,69);
            sizeEx = HUB_H(4);
            onLBSelChanged = "['recipient', _this] call RPG_fnc_selectRpgRecord;";
        };
        class MoneyAmount: RPG_RscEdit { idc = 8741; HUB_BOX(86,58,66.5,7); sizeEx = HUB_H(5); };
        class MoneySendButton: RPG_HubButton
        {
            idc = 8742;
            HUB_BOX(86,67,66.5,7.5);
            sizeEx = HUB_H(4.6);
            text = "SEND";
            action = "[] call RPG_fnc_sendMoneyFromHub;";
        };
        class MoneyStatus: RPG_HubInfo { idc = 8743; HUB_BOX(85.5,77,67.5,14); size = HUB_H(4); };
    };
};

#undef HUB_NAV
#undef HUB_NAV_BUTTON
#undef HUB_STAT
#undef HUB_SKILL
