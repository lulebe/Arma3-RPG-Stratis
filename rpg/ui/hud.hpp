// The status bar shown while playing. Included by description.ext, inside class RscTitles.
// RPG_fnc_refreshHud fills it.
//
// Positions are in square units, measured from the bottom right corner of the screen: HUD_X(75) is 75
// units left of the right edge, HUD_Y(6) is 6 units above the bottom edge. The corner is free in Arma's
// standard layout: the chat and the squad bar are at the bottom left, the GPS is higher up on the right,
// and the weapon, stamina and vehicle panels are at the top.
#define HUD_UNIT (0.008 * (safezoneH min (safezoneW / 1.2)))
#define HUD_QUOTE(TEXT) #TEXT
#define HUD_X(N) HUD_QUOTE(safezoneX + safezoneW - (N) * 0.75 * HUD_UNIT)
#define HUD_Y(N) HUD_QUOTE(safezoneY + safezoneH - (N) * HUD_UNIT)
#define HUD_W(N) HUD_QUOTE((N) * 0.75 * HUD_UNIT)
#define HUD_H(N) HUD_QUOTE((N) * HUD_UNIT)
#define HUD_BOX(X,Y,W,H) x = HUD_X(X); y = HUD_Y(Y); w = HUD_W(W); h = HUD_H(H)
// The bleedout display is centred on the screen instead.
#define HUD_CENTER_X(N) HUD_QUOTE(safezoneX + 0.5 * safezoneW + (N) * 0.75 * HUD_UNIT)
#define HUD_CENTER_BOX(X,Y,W,H) x = HUD_CENTER_X(X); y = HUD_Y(Y); w = HUD_W(W); h = HUD_H(H)

// The subtitles are 100 units wide, or less on narrow screens, where they would run into the notices.
#define HUD_SUBTITLE_W(MARGIN) HUD_QUOTE(((75 * HUD_UNIT) min (0.5 * safezoneW - 8.25 * HUD_UNIT)) - (MARGIN) * 0.75 * HUD_UNIT)

// One notice: panel, coloured bar at its left edge, icon and text.
#define HUD_NOTICE(NAME,IDC,IDCBAR,IDCICON,IDCTEXT,Y) \
    class NAME: RPG_RscText { idc = IDC; HUD_BOX(59,Y,58,10); colorBackground[] = {0.05, 0.075, 0.07, 0.86}; }; \
    class NAME##Bar: RPG_RscText { idc = IDCBAR; HUD_BOX(59,Y,0.8,10); }; \
    class NAME##Icon: RPG_RscPicture { idc = IDCICON; HUD_BOX(57,Y - 1.9,6.2,6.2); }; \
    class NAME##Text: RPG_HubInfo { idc = IDCTEXT; HUD_BOX(50,Y,48.5,10); size = HUD_H(3); }

class RPG_HUD
{
    idd = -1;
    duration = 1e+10;
    fadeIn = 0.2;
    fadeOut = 0.2;
    movingEnable = 0;
    onLoad = "params ['_display']; uiNamespace setVariable ['RPG_HUDDisplay', _display]; {(_display displayCtrl _x) ctrlShow false} forEach [9120, 9124, 9125];";
    onUnload = "uiNamespace setVariable ['RPG_HUDDisplay', displayNull];";

    class controls
    {
        class HudPanel: RPG_RscText { HUD_BOX(79,7,78,6); colorBackground[] = {0.05, 0.075, 0.07, 0.82}; };
        class HudSheen: RPG_HubSheen { HUD_BOX(79,7,78,3); };
        class HudAccent: RPG_RscText { HUD_BOX(79,7.35,78,0.35); colorBackground[] = {0.95, 0.68, 0.27, 1}; };

        // --- Health ---
        class HudHealthIcon: RPG_RscPicture { idc = 9101; HUD_BOX(77.8,6.2,4.4,4.4); text = "rpg\ui\images\skill_stamina_ca.paa"; };
        class HudHealthTrack: RPG_RscText { HUD_BOX(72.6,5.7,14.5,3.4); colorBackground[] = {0, 0, 0, 0.55}; };
        class HudHealthBar: RPG_HubBar { idc = 9103; HUD_BOX(72.6,5.7,14.5,3.4); };
        class HudHealthValue: RPG_HubTitle { idc = 9104; style = 2; HUD_BOX(72.6,5.8,14.5,3.6); sizeEx = HUD_H(3.3); colorText[] = {0.98, 0.96, 0.83, 1}; text = "--"; };
        class HudDivider1: RPG_RscText { HUD_BOX(56.6,6,0.2,4); colorBackground[] = {1, 1, 1, 0.14}; };

        // --- First Aid Kits ---
        class HudMedicalIcon: RPG_RscPicture { idc = 9118; HUD_BOX(55.2,6.1,4.2,4.2); text = "rpg\ui\images\skill_medical_ca.paa"; };
        class HudMedicalValue: RPG_HubTitle { idc = 9105; HUD_BOX(50.8,6.1,4.6,4.4); sizeEx = HUD_H(3.7); colorText[] = {0.98, 0.96, 0.83, 1}; text = "--"; };
        class HudDivider2: HudDivider1 { HUD_BOX(45.6,6,0.2,4); };

        // --- Level and XP toward the next one ---
        class HudLevelIcon: RPG_RscPicture { HUD_BOX(44.2,6.5,5,5); colorText[] = {0.95, 0.68, 0.27, 1}; text = "rpg\ui\images\level_ca.paa"; };
        class HudLevelValue: RPG_HubTitle { idc = 9106; style = 2; HUD_BOX(44.2,5.6,5,3); sizeEx = HUD_H(2.8); colorText[] = {0.98, 0.96, 0.83, 1}; text = "--"; };
        class HudXpTrack: RPG_RscText { HUD_BOX(38.6,4.8,8.6,1.6); colorBackground[] = {0, 0, 0, 0.55}; };
        class HudXpBar: RPG_HubBar { idc = 9102; HUD_BOX(38.6,4.8,8.6,1.6); };
        class HudDivider3: HudDivider1 { HUD_BOX(28.6,6,0.2,4); };

        // --- Skill points ---
        class HudPointsIcon: RPG_RscPicture { idc = 9119; HUD_BOX(27.2,6,4,4); text = "rpg\ui\images\points_ca.paa"; };
        class HudPointsValue: HudMedicalValue { idc = 9121; HUD_BOX(23,6.1,4.6,4.4); };
        class HudDivider4: HudDivider1 { HUD_BOX(17.8,6,0.2,4); };

        // --- Credits ---
        class HudMoneyIcon: RPG_RscPicture { HUD_BOX(16.4,6,4,4); colorText[] = {0.98, 0.78, 0.38, 1}; text = "rpg\ui\images\page_money_ca.paa"; };
        class HudMoneyValue: HudMedicalValue { idc = 9107; HUD_BOX(12.2,6.2,11.2,4.4); sizeEx = HUD_H(3.1); };

        // --- Notices, above the bar: the older one lies directly above it (RPG_fnc_showNotice) ---
        HUD_NOTICE(HudNotice0,9130,9132,9134,9136,18.4);
        HUD_NOTICE(HudNotice1,9131,9133,9135,9137,29);

        // --- Bleedout, while downed ---
        class HudBleedoutPanel: RPG_RscText { idc = 9115; HUD_CENTER_BOX(-26,34,52,9); colorBackground[] = {0.05, 0.075, 0.07, 0.82}; };
        class HudBleedoutIcon: RPG_RscPicture { idc = 9116; HUD_CENTER_BOX(-24.8,32.8,6.6,6.6); colorText[] = {0.92, 0.28, 0.18, 1}; text = "rpg\ui\images\skill_stamina_ca.paa"; };
        class HudBleedoutText: RPG_HubTitle { idc = 9112; HUD_CENTER_BOX(-17.6,33.4,42,4.8); sizeEx = HUD_H(4.2); colorText[] = {0.98, 0.72, 0.62, 1}; };
        class HudBleedoutTrack: RPG_RscText { idc = 9117; HUD_CENTER_BOX(-17,28.2,41.6,1.9); colorBackground[] = {0, 0, 0, 0.55}; };
        class HudBleedoutBar: RPG_HubBar { idc = 9111; HUD_CENTER_BOX(-17,28.2,41.6,1.9); colorBar[] = {0.92, 0.28, 0.18, 1}; };

        // --- Subtitles of conversations between other players and NPCs ---
        // RPG_fnc_dialogueClientEvent makes the panel as high as the text; its lower edge stays in place.
        class HudSubtitlePanel: RPG_RscText { idc = 9125; x = HUD_CENTER_X(-50); y = HUD_Y(23); w = HUD_SUBTITLE_W(0); h = HUD_H(10); colorBackground[] = {0.05, 0.075, 0.07, 0.86}; };
        class HudSubtitleBar: RPG_RscText { idc = 9124; HUD_CENTER_BOX(-50,23,0.6,10); colorBackground[] = {0.95, 0.68, 0.27, 1}; };
        class HudSubtitle: RPG_HubInfo { idc = 9120; x = HUD_CENTER_X(-48.6); y = HUD_Y(22.2); w = HUD_SUBTITLE_W(2.4); h = HUD_H(8.4); size = HUD_H(3.7); };
    };
};

#undef HUD_NOTICE
#undef HUD_UNIT
#undef HUD_QUOTE
#undef HUD_X
#undef HUD_Y
#undef HUD_W
#undef HUD_H
#undef HUD_BOX
#undef HUD_CENTER_X
#undef HUD_CENTER_BOX
#undef HUD_SUBTITLE_W
