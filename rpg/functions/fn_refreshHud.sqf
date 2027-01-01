if (!hasInterface || {isNull player}) exitWith {};
private _display = uiNamespace getVariable ["RPG_HUDDisplay", displayNull];
if (isNull _display) exitWith {};

private _character = missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew];
private _stateReceived = missionNamespace getVariable ["RPG_clientStateReceived", false];
private _downed = (player getVariable ["RPG_isDowned", false]) || {player getVariable ["RPG_localDowned", false]};
private _health = if (alive player) then {1 - (damage player)} else {0};
(_display displayCtrl 9103) progressSetPosition (_health max 0 min 1);
(_display displayCtrl 9104) ctrlSetText (if (_downed) then {"DOWN"} else {format ["%1%2", round (_health * 100), "%"]});
private _healthColor = switch (true) do {
    case (_downed || {_health < 0.3}): {[0.86, 0.27, 0.2, 1]};
    case (_health < 0.65): {[0.88, 0.58, 0.2, 1]};
    default {[0.36, 0.64, 0.34, 1]};
};
{(_display displayCtrl _x) ctrlSetTextColor _healthColor} forEach [9101, 9103];

private _bleedoutBar = _display displayCtrl 9111;
private _bleedoutText = _display displayCtrl 9112;
if (_downed) then {
    private _expiresAt = player getVariable ["RPG_downedUntil", -1];
    if (_expiresAt isEqualType 0 && {_expiresAt > 0}) then {
        private _remaining = (_expiresAt - serverTime) max 0;
        private _downedDuration = player getVariable ["RPG_downedDuration", RPG_downedDurationSeconds];
        private _fraction = (_remaining / _downedDuration) max 0 min 1;
        _bleedoutBar progressSetPosition _fraction;
        _bleedoutText ctrlSetText format ["BLEEDOUT  %1 S", ceil _remaining];
    } else {
        _bleedoutBar progressSetPosition 0;
        _bleedoutText ctrlSetText "BLEEDOUT";
    };
} else {
    _bleedoutBar progressSetPosition 0;
    _bleedoutText ctrlSetText "";
};
{(_display displayCtrl _x) ctrlShow _downed} forEach [9111, 9112, 9115, 9116, 9117];

private _iconOff = [0.42, 0.48, 0.44, 1];
private _skillPoints = [_character, "skillPoints", 0] call RPG_fnc_characterRecordGet;
(_display displayCtrl 9119) ctrlSetTextColor ([_iconOff, [0.8, 0.62, 0.95, 1]] select (_skillPoints > 0));
if (_stateReceived) then {
    private _level = [_character, "level", 1] call RPG_fnc_characterRecordGet;
    private _xp = [_character, "xp", 0] call RPG_fnc_characterRecordGet;
    (_display displayCtrl 9106) ctrlSetText str _level;
    (_display displayCtrl 9102) progressSetPosition ((_xp / RPG_xpPerLevel - (_level - 1)) max 0 min 1);
    (_display displayCtrl 9121) ctrlSetText str _skillPoints;
    (_display displayCtrl 9107) ctrlSetText (([_character, "money", 0] call RPG_fnc_characterRecordGet) toFixed 0);
} else {
    (_display displayCtrl 9102) progressSetPosition 0;
    {(_display displayCtrl _x) ctrlSetText "--"} forEach [9106, 9121, 9107];
};

// RPG_clientCharacterId is set with the first real character record, so loading a saved level shows nothing.
if !(isNil "RPG_clientCharacterId") then {
    private _level = [RPG_clientCharacterState, "level", 1] call RPG_fnc_characterRecordGet;
    if (isNil "RPG_hudLevel") then {RPG_hudLevel = _level};
    private _gained = _level - RPG_hudLevel;
    RPG_hudLevel = _level;
    if (_gained > 0) then {
        [
            "LEVEL UP!",
            format ["You are level %1: +%2 skill point%3.", _level, _gained, ["", "s"] select (_gained > 1)],
            "rpg\ui\images\points_ca.paa",
            [0.95, 0.68, 0.27, 1],
            "RPG_levelUp"
        ] call RPG_fnc_showNotice;
    };
};

// Sounds of notices wait until this time, so that they do not play over each other or over the quest banner.
if (isNil "RPG_hudSoundUntil") then {
    RPG_hudSoundUntil = 0;
    RPG_hudSound = objNull;
};
[_display] call RPG_fnc_refreshQuestBanner;

// Notices, see RPG_fnc_showNotice. Records: [title, text, icon, colour, end time or -1 while it waits, sound].
if (isNil "RPG_notices") then {RPG_notices = []};
private _expired = RPG_notices select {(_x select 4) >= 0 && {time > (_x select 4)}};
{RPG_notices deleteAt (RPG_notices find _x)} forEach _expired;
private _shown = RPG_notices select [0, 2];
if (!dialog && {!visibleMap}) then {
    {
        private _sound = _x select 5;
        private _isWaiting = (_x select 4) < 0;
        if (_isWaiting && {_sound isNotEqualTo ""} && {time < RPG_hudSoundUntil}) exitWith {};
        if (_isWaiting) then {
            _x set [4, time + RPG_noticeSeconds];
            if (_sound isNotEqualTo "") then {
                RPG_hudSound = playSound _sound;
                RPG_hudSoundUntil = time + RPG_hudSoundSeconds;
            };
        };
    } forEach _shown;
};
for "_slot" from 0 to 1 do {
    private _notice = _shown param [_slot, []];
    private _isShown = _notice isNotEqualTo [] && {(_notice select 4) >= 0};
    private _controls = [9130, 9132, 9134, 9136] apply {_display displayCtrl (_x + _slot)};
    {_x ctrlShow _isShown} forEach _controls;
    if (_isShown) then {
        _controls params ["_panel", "_bar", "_icon", "_textControl"];
        _notice params ["_title", "_text", "_picture", "_color"];
        _bar ctrlSetBackgroundColor _color;
        _icon ctrlSetText _picture;
        _icon ctrlSetTextColor _color;
        private _titleText = text _title;
        _titleText setAttributes [
            "font", "RobotoCondensedBold", "size", "1.15", "color", _color call BIS_fnc_colorRGBAtoHTML
        ];
        _textControl ctrlSetStructuredText composeText [_titleText, lineBreak, text _text];
        // Centred in the panel, whether the text has one line or two.
        (ctrlPosition _panel) params ["", "_panelY", "", "_panelHeight"];
        _textControl ctrlSetPositionY (_panelY + (_panelHeight - ctrlTextHeight _textControl) / 2);
        _textControl ctrlCommit 0;
    };
};
