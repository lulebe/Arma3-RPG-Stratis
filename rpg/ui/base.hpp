// The look shared by all windows: measures, panels, texts, lists and buttons. Included by description.ext
// after the RPG_Rsc base classes and before the windows.
//
// All positions are on a canvas of 160 x 100 square units, centred on the screen. The canvas takes 75 %
// of the screen height, or of the width on 4:3 and 5:4 screens. Text sizes use the same unit, so the
// layout is the same for every screen shape and interface size. The first number of HUB_UNIT scales
// all windows together: 0.01 would fill the screen.
#define HUB_UNIT (0.0075 * (safezoneH min (safezoneW / 1.2)))
#define HUB_QUOTE(TEXT) #TEXT
#define HUB_X(N) HUB_QUOTE(safezoneX + 0.5 * safezoneW + ((N) - 80) * 0.75 * HUB_UNIT)
#define HUB_Y(N) HUB_QUOTE(safezoneY + 0.5 * safezoneH + ((N) - 50) * HUB_UNIT)
#define HUB_W(N) HUB_QUOTE((N) * 0.75 * HUB_UNIT)
#define HUB_H(N) HUB_QUOTE((N) * HUB_UNIT)
#define HUB_BOX(X,Y,W,H) x = HUB_X(X); y = HUB_Y(Y); w = HUB_W(W); h = HUB_H(H)
// The same units, but counted upwards from the bottom edge of the screen.
#define HUB_BOTTOM(N) HUB_QUOTE(safezoneY + safezoneH - (N) * HUB_UNIT)
#define HUB_BOTTOM_BOX(X,Y,W,H) x = HUB_X(X); y = HUB_BOTTOM(Y); w = HUB_W(W); h = HUB_H(H)

// A dark panel with a light sheen at its top.
#define HUB_PANEL(NAME,IDC,IDCSHEEN,X,Y,W,H) \
    class NAME: RPG_HubPanel { idc = IDC; HUB_BOX(X,Y,W,H); }; \
    class NAME##Sheen: RPG_HubSheen { idc = IDCSHEEN; HUB_BOX(X,Y,W,5); }

// The frame of a large window: base, map pattern, picture strip (idc 9000) and the back of the close button.
#define HUB_WINDOW(BANNER) \
    class Base: RPG_RscText { HUB_BOX(3,3,154,94); colorBackground[] = {0.05, 0.07, 0.07, 1}; }; \
    class Backdrop: RPG_RscPicture { HUB_BOX(3,18,154,79); text = "rpg\ui\images\backdrop_co.paa"; }; \
    class Banner: RPG_RscPicture { idc = 9000; HUB_BOX(3,3,154,14.5); text = BANNER; }; \
    class Accent: RPG_RscText { HUB_BOX(3,17.5,154,0.5); colorBackground[] = {0.95, 0.68, 0.27, 1}; }; \
    HUB_CLOSE_BACK(150,7.75)

// The X that closes a window has two parts: its picture (controlsBackground) and the button above it
// (controls). The button gets no mouse input without an idc.
#define HUB_CLOSE_BACK(X,Y) \
    class CloseBack: RPG_RscText { HUB_BOX(X,Y,5,5); colorBackground[] = {0.05, 0.075, 0.07, 0.86}; }; \
    class CloseIcon: RPG_RscPicture { HUB_BOX(X + 0.75,Y + 0.75,3.5,3.5); colorText[] = {0.98, 0.96, 0.83, 1}; text = "rpg\ui\images\close_ca.paa"; }
#define HUB_CLOSE_BUTTON(IDC,X,Y) \
    class CloseButton: RPG_HubCloseButton { idc = IDC; HUB_BOX(X,Y,5,5); }

class RPG_HubPanel: RPG_RscText
{
    colorBackground[] = {0.085, 0.12, 0.11, 0.88};
};

class RPG_HubSheen: RPG_RscPicture
{
    colorText[] = {0.8, 1, 0.85, 0.07};
    text = "rpg\ui\images\sheen_ca.paa";
};

class RPG_HubText: RPG_RscText
{
    sizeEx = HUB_H(3.4);
};

class RPG_HubTitle: RPG_RscText
{
    font = "RobotoCondensedBold";
    sizeEx = HUB_H(3.9);
    colorText[] = {0.78, 0.86, 0.64, 1};
};

class RPG_HubInfo: RPG_RscStructuredText
{
    size = HUB_H(3.7);
};

class RPG_HubBar: RPG_RscProgress
{
    colorFrame[] = {0, 0, 0, 0};
    colorBar[] = {0.95, 0.68, 0.27, 1};
    texture = "#(argb,8,8,3)color(1,1,1,1)";
};

class RPG_HubList: RPG_RscListBox
{
    sizeEx = HUB_H(3.6);
    rowHeight = HUB_H(5.4);
    colorBackground[] = {0, 0, 0, 0};
};

class RPG_HubButton: RPG_RscButton
{
    font = "RobotoCondensedBold";
    sizeEx = HUB_H(3.9);
    colorBackground[] = {0.2, 0.29, 0.22, 1};
    colorBackgroundActive[] = {0.32, 0.44, 0.33, 1};
    colorFocused[] = {0.27, 0.38, 0.29, 1};
};

// Without colour of its own, so that the picture and label under it stay visible.
class RPG_HubNavButton: RPG_RscButton
{
    colorBackground[] = {0, 0, 0, 0};
    colorBackgroundActive[] = {1, 1, 1, 0.08};
    colorFocused[] = {1, 1, 1, 0.04};
};

class RPG_HubCloseButton: RPG_HubNavButton
{
    colorBackgroundActive[] = {0.92, 0.3, 0.22, 0.6};
    action = "closeDialog 0;";
};
