// Client: shows the banners queued by RPG_fnc_showQuestBanner one after another. Called by RPG_fnc_refreshHud.
// They do not wait for windows: windows and the map cover the HUD, so the banner is created on the one that is
// open, and again elsewhere when that changes.
params ["_hudDisplay"];

if (isNil "RPG_questBanners") then {RPG_questBanners = []};
if (RPG_questBanners isNotEqualTo []) then {
    private _endTime = (RPG_questBanners select 0) get "endTime";
    if (_endTime >= 0 && {time > _endTime}) then {RPG_questBanners deleteAt 0};
};

private _controls = uiNamespace getVariable ["RPG_questBannerControls", []];
if (RPG_questBanners isEqualTo []) exitWith {
    {ctrlDelete _x} forEach _controls;
    uiNamespace setVariable ["RPG_questBannerControls", []];
};
private _banner = RPG_questBanners select 0;
private _isNew = (_banner get "endTime") < 0;

private _parent = _hudDisplay;
if (visibleMap) then {_parent = findDisplay 12};
// Arma's inventory and every window in rpg\ui.
{
    if (!isNull (findDisplay _x)) then {_parent = findDisplay _x};
} forEach [602, 8450, 8460, 8470, 9480, 9500, 9600, 9700];

private _shownOn = ctrlParent (_controls param [0, controlNull]);
if (_isNew || {!(_shownOn isEqualTo _parent)}) then {
    {ctrlDelete _x} forEach _controls;
    _controls = [
        "RPG_QuestBannerPanel", "RPG_QuestBannerTop", "RPG_QuestBannerBottom",
        "RPG_QuestBannerTitle", "RPG_QuestBannerName", "RPG_QuestBannerDetails"
    ] apply {_parent ctrlCreate [_x, -1]};
    // Clicks go through to the window below.
    {_x ctrlEnable false} forEach _controls;
    uiNamespace setVariable ["RPG_questBannerControls", _controls];
};
_controls params ["_panel", "_top", "_bottom", "_titleControl", "_nameControl", "_detailsControl"];

private _color = _banner get "color";
{_x ctrlSetBackgroundColor _color} forEach [_top, _bottom];
_titleControl ctrlSetTextColor _color;
_titleControl ctrlSetText (_banner get "heading");
{
    _x params ["_control", "_text"];
    if ((ctrlText _control) isNotEqualTo _text) then {
        _control ctrlSetText _text;
        // Text that is too long for the line gets smaller.
        private _width = ctrlTextWidth _control;
        private _maxWidth = (ctrlPosition _control) select 2;
        if (_width > _maxWidth) then {_control ctrlSetFontHeight ((ctrlFontHeight _control) * _maxWidth / _width)};
    };
} forEach [[_nameControl, _banner get "name"], [_detailsControl, _banner get "details"]];

// The panel ends below the last line that has text.
(ctrlPosition _top) params ["", "_topY", "", "_lineHeight"];
(ctrlPosition _detailsControl) params ["", "_bottomY", "", "_detailsHeight"];
if ((_banner get "details") isNotEqualTo "") then {_bottomY = _bottomY + _detailsHeight};
_bottom ctrlSetPositionY _bottomY;
_bottom ctrlCommit 0;
_panel ctrlSetPositionH (_bottomY + _lineHeight - _topY);
_panel ctrlCommit 0;

if (_isNew) then {
    _banner set ["endTime", time + (_banner get "seconds")];
    // A sound that still plays, such as that of the quest's last objective, makes way for this one.
    deleteVehicle RPG_hudSound;
    RPG_hudSound = playSound (_banner get "sound");
    RPG_hudSoundUntil = time + RPG_hudSoundSeconds;
    {
        _x ctrlSetFade 1;
        _x ctrlCommit 0;
        _x ctrlSetFade 0;
        _x ctrlCommit 0.25;
    } forEach _controls;
};
