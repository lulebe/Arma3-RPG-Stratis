// The merchant menu and the home terminals. Both windows have the same controls: SHOP_BACKGROUND holds
// what cannot be clicked, SHOP_CONTROLS the lists and buttons. P is the start of their idcs, 948 for
// the merchant menu and 950 for the home terminals:
//   0 message, 1 title, 2 categories, 3 items, 4 picture, 5 details, 6 button, 7 close, 8 balance, 9 name
// Use P##n only directly, never as an argument of another macro: Arma does not join it there.

#define SHOP_BACKGROUND(P,BANNER) \
    HUB_WINDOW(BANNER); \
    class Title: RPG_HubTitle { idc = P##1; HUB_BOX(12.2,6.75,104,7); sizeEx = HUB_H(6.8); colorText[] = {0.98, 0.96, 0.83, 1}; }; \
    class BalanceBack: RPG_RscText { HUB_BOX(118,7.75,30.5,5); colorBackground[] = {0.05, 0.075, 0.07, 0.86}; }; \
    class BalanceIcon: RPG_RscPicture { HUB_BOX(119.2,8.25,4,4); colorText[] = {0.98, 0.78, 0.38, 1}; text = "rpg\ui\images\page_money_ca.paa"; }; \
    class Balance: RPG_HubTitle { idc = P##8; style = 1; HUB_BOX(123.5,7.75,24.5,5); sizeEx = HUB_H(4.2); colorText[] = {0.98, 0.96, 0.83, 1}; }; \
    class CategoryPanel: RPG_HubPanel { HUB_BOX(4.5,19.5,42,76); }; \
    class CategorySheen: RPG_HubSheen { HUB_BOX(4.5,19.5,42,5); }; \
    class ItemPanel: RPG_HubPanel { HUB_BOX(48,19.5,61,76); }; \
    class ItemSheen: RPG_HubSheen { HUB_BOX(48,19.5,61,5); }; \
    class DetailPanel: RPG_HubPanel { HUB_BOX(110.5,19.5,45,76); }; \
    class PictureBack: RPG_RscText { HUB_BOX(111.5,20.5,43,24.2); colorBackground[] = {0.02, 0.035, 0.035, 0.75}; }; \
    class PictureSheen: RPG_HubSheen { HUB_BOX(111.5,20.5,43,8); }; \
    class Picture: RPG_RscPicture { idc = P##4; style = 2096; HUB_BOX(111.5,20.5,43,24.2); }; \
    class PictureLine: RPG_RscText { HUB_BOX(111.5,44.7,43,0.4); colorBackground[] = {0.95, 0.68, 0.27, 1}; }; \
    class ItemName: RPG_HubInfo { idc = P##9; HUB_BOX(111.2,46.2,43.5,9.6); size = HUB_H(4.1); }; \
    class ItemDetails: RPG_HubInfo { idc = P##5; HUB_BOX(111.2,56.4,43.5,22.6); size = HUB_H(3.5); }; \
    class Message: RPG_HubInfo { idc = P##0; HUB_BOX(111.2,79.6,43.5,7.2); size = HUB_H(3.4); }

#define SHOP_CONTROLS(P,REFRESH,SELECT,USE) \
    class Categories: RPG_HubList { idc = P##2; HUB_BOX(5,20.2,41,74.6); sizeEx = HUB_H(3.5); onLBSelChanged = REFRESH; }; \
    class Items: RPG_HubList { idc = P##3; HUB_BOX(48.5,20.2,60,74.6); sizeEx = HUB_H(3.5); rowHeight = HUB_H(6.2); onLBSelChanged = SELECT; }; \
    class UseButton: RPG_HubButton { idc = P##6; HUB_BOX(111.5,87.5,43,7); sizeEx = HUB_H(4.6); action = USE; }; \
    class CloseButton: RPG_HubCloseButton { idc = P##7; HUB_BOX(150,7.75,5,5); }

class RPG_MerchantMenu
{
    idd = 9480;
    movingEnable = 0;
    enableSimulation = 1;
    onUnload = "uiNamespace setVariable ['RPG_merchantMenuOpen', false];";

    class controlsBackground
    {
        SHOP_BACKGROUND(948,"rpg\ui\images\banner_shop_co.paa");
        class TitleIcon: RPG_RscPicture { HUB_BOX(6.2,7.75,5,5); colorText[] = {0.95, 0.68, 0.27, 1}; text = "rpg\ui\images\shop_ca.paa"; };
    };
    class controls
    {
        SHOP_CONTROLS(948,"[] call RPG_fnc_refreshMerchantMenu;","[] call RPG_fnc_selectMerchantItem;","[] call RPG_fnc_buyMerchantItem;");
    };
};

class RPG_HomeTerminal
{
    idd = 9500;
    movingEnable = 0;
    enableSimulation = 1;

    class controlsBackground
    {
        SHOP_BACKGROUND(950,"");
        class TitleIcon: RPG_RscPicture { idc = 9511; HUB_BOX(6.2,7.75,5,5); colorText[] = {0.95, 0.68, 0.27, 1}; };
    };
    class controls
    {
        SHOP_CONTROLS(950,"[] call RPG_fnc_refreshHomeTerminal;","[] call RPG_fnc_selectHomeTerminalItem;","[] call RPG_fnc_useHomeTerminalItem;");
    };
};

#undef SHOP_BACKGROUND
#undef SHOP_CONTROLS
