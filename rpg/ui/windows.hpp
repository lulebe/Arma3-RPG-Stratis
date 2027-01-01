// The smaller windows: conversation, interaction menu, buying a home, and the sleep screen.

// Lower middle of the screen, above the status bar. The answers are only there while the player can pick
// one; RPG_fnc_dialogueClientEvent makes their panel as high as they need, up to the 5 rows it has here.
class RPG_DialogueMenu
{
    idd = 8470;
    movingEnable = 0;
    enableSimulation = 1;
    onKeyDown = "_this call RPG_fnc_dialogueKey";
    onUnload = "_this call RPG_fnc_dialogueUnload";

    class controlsBackground
    {
        class LinePanel: RPG_RscText { HUB_BOTTOM_BOX(13,62,134,24); colorBackground[] = {0.05, 0.075, 0.07, 0.92}; };
        class LineSheen: RPG_HubSheen { HUB_BOTTOM_BOX(13,62,134,5); };
        class LineAccent: RPG_RscText { HUB_BOTTOM_BOX(13,62.5,134,0.5); colorBackground[] = {0.95, 0.68, 0.27, 1}; };
        class SpeakerIcon: RPG_RscPicture { idc = 9405; HUB_BOTTOM_BOX(14.5,60.7,4.6,4.6); };
        class SpeakerName: RPG_HubTitle { idc = 9401; HUB_BOTTOM_BOX(19.8,61.2,125,5.6); sizeEx = HUB_H(4.6); colorText[] = {0.98, 0.78, 0.38, 1}; };
        class Line: RPG_HubInfo { idc = 9402; HUB_BOTTOM_BOX(14.2,55,131.6,16.8); size = HUB_H(4.1); };
        class OptionsPanel: RPG_RscText { idc = 9404; HUB_BOTTOM_BOX(13,37,134,27.6); colorBackground[] = {0.05, 0.075, 0.07, 0.92}; };
    };
    class controls
    {
        class DialogueOptions: RPG_HubList
        {
            idc = 9403;
            HUB_BOTTOM_BOX(13.8,36.2,132.4,26);
            sizeEx = HUB_H(4);
            rowHeight = HUB_H(5.2);
            onMouseButtonClick = "if ((_this select 1) == 0) then {[] call RPG_fnc_dialogueSelect}";
        };
        // Just below the line, where the answers appear afterwards. Shown while a line runs.
        class SkipButton: RPG_HubButton
        {
            idc = 9406;
            HUB_BOTTOM_BOX(127,37,20,6);
            text = "SKIP";
            action = "[uiNamespace getVariable ['RPG_dialogueSkipChoice', '']] call RPG_fnc_dialogueSendChoice;";
        };
    };
};

// Same place as the answers of a conversation. RPG_fnc_openOptionMenu fills it and sets the height.
class RPG_InteractMenu
{
    idd = 8460;
    movingEnable = 0;
    enableSimulation = 1;

    class controlsBackground
    {
        class TitlePanel: RPG_RscText { HUB_BOTTOM_BOX(45,45.5,70,7.5); colorBackground[] = {0.05, 0.075, 0.07, 0.92}; };
        class TitleSheen: RPG_HubSheen { HUB_BOTTOM_BOX(45,45.5,70,5); };
        class TitleAccent: RPG_RscText { HUB_BOTTOM_BOX(45,46,70,0.5); colorBackground[] = {0.95, 0.68, 0.27, 1}; };
        class TitleIcon: RPG_RscPicture { idc = 9302; HUB_BOTTOM_BOX(46.5,44,4.6,4.6); colorText[] = {0.95, 0.68, 0.27, 1}; };
        class InteractTitle: RPG_HubTitle { idc = 9300; HUB_BOTTOM_BOX(51.8,44.5,56,5.6); sizeEx = HUB_H(4.6); colorText[] = {0.98, 0.96, 0.83, 1}; };
        class CloseIcon: RPG_RscPicture { HUB_BOTTOM_BOX(109.75,43.45,3.5,3.5); colorText[] = {0.98, 0.96, 0.83, 1}; text = "rpg\ui\images\close_ca.paa"; };
        class OptionsPanel: RPG_RscText { idc = 9303; HUB_BOTTOM_BOX(45,37,70,27.6); colorBackground[] = {0.05, 0.075, 0.07, 0.92}; };
    };
    class controls
    {
        class InteractList: RPG_HubList
        {
            idc = 9301;
            HUB_BOTTOM_BOX(45.8,36.2,68.4,26);
            sizeEx = HUB_H(4);
            rowHeight = HUB_H(5.2);
            onLBSelChanged = "_this call RPG_fnc_chooseOption;";
        };
        class CloseButton: RPG_HubCloseButton { idc = 9304; HUB_BOTTOM_BOX(109,44.2,5,5); };
    };
};

class RPG_HomePurchase
{
    idd = 9700;
    movingEnable = 0;
    enableSimulation = 1;

    class controlsBackground
    {
        class Base: RPG_RscText { HUB_BOX(35,18,90,64); colorBackground[] = {0.05, 0.07, 0.07, 1}; };
        class Backdrop: RPG_RscPicture { HUB_BOX(35,37,90,45); text = "rpg\ui\images\backdrop_co.paa"; };
        class HomeArt: RPG_RscPicture { idc = 9707; HUB_BOX(35,18,90,33.75); text = "rpg\ui\images\home_art_co.paa"; };
        class Accent: RPG_RscText { HUB_BOX(35,51.75,90,0.5); colorBackground[] = {0.95, 0.68, 0.27, 1}; };
        HUB_CLOSE_BACK(118.5,19.5);
        class HomeIcon: RPG_RscPicture { HUB_BOX(37.5,54.3,7,7); colorText[] = {0.45, 0.72, 0.92, 1}; text = "rpg\ui\images\home_ca.paa"; };
        class HomeName: RPG_HubTitle { idc = 9701; HUB_BOX(45.5,54.3,48,7); sizeEx = HUB_H(5.2); colorText[] = {0.98, 0.96, 0.83, 1}; };
        class PriceIcon: RPG_RscPicture { HUB_BOX(94,55,5.6,5.6); colorText[] = {0.98, 0.78, 0.38, 1}; text = "rpg\ui\images\page_money_ca.paa"; };
        class Price: RPG_HubTitle { idc = 9702; style = 1; HUB_BOX(99,54.3,24,7); sizeEx = HUB_H(5.2); colorText[] = {0.98, 0.78, 0.38, 1}; };
        class HomeInfo: RPG_HubInfo { idc = 9703; HUB_BOX(37,62.8,86,8.4); };
    };
    class controls
    {
        class BuyButton: RPG_HubButton
        {
            idc = 9704;
            HUB_BOX(37.5,72.5,55,7);
            sizeEx = HUB_H(4.6);
            text = "BUY";
            action = "closeDialog 0; [uiNamespace getVariable 'RPG_homePurchaseId', player] remoteExecCall ['RPG_fnc_requestHomePurchase', 2];";
        };
        class CancelButton: RPG_HubButton
        {
            idc = 9705;
            HUB_BOX(94,72.5,28.5,7);
            colorBackground[] = {0.1, 0.14, 0.13, 1};
            colorBackgroundActive[] = {0.23, 0.31, 0.25, 1};
            colorFocused[] = {0.16, 0.22, 0.19, 1};
            text = "CANCEL";
            action = "closeDialog 0;";
        };
        HUB_CLOSE_BUTTON(9706,118.5,19.5);
    };
};

class RPG_SleepScreen
{
    idd = 9600;
    movingEnable = 0;
    enableSimulation = 1;
    // Swallows every key, including Esc. The screen closes itself.
    onKeyDown = "true";

    class controls
    {
        class SleepBackdrop: RPG_RscText
        {
            x = safezoneXAbs;
            y = safezoneY;
            w = safezoneWAbs;
            h = safezoneH;
            colorBackground[] = {0, 0, 0, 1};
        };
        // Its edges are black, so it blends into the backdrop on every screen shape.
        class SleepArt: RPG_RscPicture { HUB_BOX(-53.3,-16.7,266.6,133.3); text = "rpg\ui\images\night_co.paa"; };
        class SleepTitle: RPG_HubTitle { idc = 9601; style = 2; HUB_BOX(0,36,160,8); sizeEx = HUB_H(6.4); text = "SLEEPING UNTIL"; };
        class SleepTime: RPG_HubTitle { idc = 9602; style = 2; HUB_BOX(0,43,160,16); sizeEx = HUB_H(14); colorText[] = {0.95, 0.68, 0.27, 1}; };
    };
};

// The banner for quests and objectives, above the crosshair. Not a window: RPG_fnc_refreshQuestBanner creates these
// controls on whatever is open, so that the banner is always on top, and sets texts, colours and the panel's height.
class RPG_QuestBannerPanel: RPG_RscText { HUB_BOX(27,7,106,23.4); colorBackground[] = {0.05, 0.075, 0.07, 0.94}; };
class RPG_QuestBannerTop: RPG_RscText { HUB_BOX(27,7,106,0.6); };
class RPG_QuestBannerBottom: RPG_RscText { HUB_BOX(27,29.8,106,0.6); };
class RPG_QuestBannerTitle: RPG_HubTitle { style = 2; HUB_BOX(27,8.7,106,9.2); sizeEx = HUB_H(8); };
class RPG_QuestBannerName: RPG_HubTitle { style = 2; HUB_BOX(29,17.7,102,6.4); sizeEx = HUB_H(5.5); colorText[] = {0.98, 0.96, 0.83, 1}; };
class RPG_QuestBannerDetails: RPG_HubTitle { style = 2; HUB_BOX(29,24.1,102,5.7); sizeEx = HUB_H(4.3); colorText[] = {0.98, 0.78, 0.38, 1}; };
