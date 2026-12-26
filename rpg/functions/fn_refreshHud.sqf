if (!hasInterface || {isNull player}) exitWith {};
private _display = uiNamespace getVariable ["RPG_HUDDisplay", displayNull];
if (isNull _display) exitWith {};

private _character = missionNamespace getVariable ["RPG_clientCharacterState", [] call RPG_fnc_characterRecordNew];
private _stateReceived = missionNamespace getVariable ["RPG_clientStateReceived", false];
private _downed = (player getVariable ["RPG_isDowned", false]) || {player getVariable ["RPG_localDowned", false]};
private _health = if (alive player) then {1 - (damage player)} else {0};
(_display displayCtrl 9103) progressSetPosition (_health max 0 min 1);
(_display displayCtrl 9104) ctrlSetText (if (_downed) then {"DOWN"} else {format ["HP %1%%", round (_health * 100)]});
if (_downed) then {
    (_display displayCtrl 9104) ctrlSetTextColor [0.92, 0.28, 0.18, 1];
} else {
    (_display displayCtrl 9104) ctrlSetTextColor [0.88, 0.92, 0.8, 1];
};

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
        _bleedoutBar ctrlShow true;
        _bleedoutText ctrlShow true;
    } else {
        _bleedoutBar progressSetPosition 0;
        _bleedoutText ctrlSetText "BLEEDOUT";
        _bleedoutBar ctrlShow true;
        _bleedoutText ctrlShow true;
    };
} else {
    _bleedoutBar progressSetPosition 0;
    _bleedoutText ctrlSetText "";
    _bleedoutBar ctrlShow false;
    _bleedoutText ctrlShow false;
};

private _firstAidKits = { _x isEqualTo "FirstAidKit" } count (items player);
(_display displayCtrl 9105) ctrlSetText format ["MED %1", _firstAidKits];

if (_stateReceived) then {
    (_display displayCtrl 9106) ctrlSetText format [
        "LV %1  SP %2",
        [_character, "level", 1] call RPG_fnc_characterRecordGet,
        [_character, "skillPoints", 0] call RPG_fnc_characterRecordGet
    ];
    (_display displayCtrl 9107) ctrlSetText format ["¤ %1", [_character, "money", 0] call RPG_fnc_characterRecordGet];
} else {
    (_display displayCtrl 9106) ctrlSetText "LVL --  /  SP --";
    (_display displayCtrl 9107) ctrlSetText "¤ --";
};

// Level-up notice. RPG_clientCharacterId is set with the first real character record, so loading a
// saved level shows nothing. Dialogs would cover the notice, so it waits until they are closed.
if !(isNil "RPG_clientCharacterId") then {
    private _level = [RPG_clientCharacterState, "level", 1] call RPG_fnc_characterRecordGet;
    if (isNil "RPG_hudLevel") then {RPG_hudLevel = _level};
    if (_level isNotEqualTo RPG_hudLevel && {!dialog}) then {
        private _gained = _level - RPG_hudLevel;
        RPG_hudLevel = _level;
        if (_gained > 0) then {
            (_display displayCtrl 9114) ctrlSetText format ["+%1 SKILL POINT%2", _gained, ["", "S"] select (_gained > 1)];
            _display setVariable ["RPG_levelUpNoticeUntil", time + RPG_levelUpNoticeSeconds];
            {
                private _control = _display displayCtrl _x;
                _control ctrlShow true;
                _control ctrlSetFade 1;
                _control ctrlCommit 0;
                _control ctrlSetFade 0;
                _control ctrlCommit 0.3;
            } forEach [9113, 9114];
        };
    };
};
private _noticeUntil = _display getVariable ["RPG_levelUpNoticeUntil", -10];
if (time > _noticeUntil) then {
    {
        private _control = _display displayCtrl _x;
        if (time > _noticeUntil + 1) then {
            _control ctrlShow false;
        } else {
            _control ctrlSetFade 1;
            _control ctrlCommit 0.5;
        };
    } forEach [9113, 9114];
};

private _activeQuestIds = (keys RPG_clientQuestStates) select {
    (RPG_clientQuestStates get _x) isEqualTo "active"
};
_activeQuestIds sort true;
private _operationName = "FREE ROAM";
if !(_activeQuestIds isEqualTo []) then {
    private _questId = _activeQuestIds select 0;
    private _definitionIndex = RPG_questDefinitions findIf {(_x select 0) isEqualTo _questId};
    _operationName = if (_definitionIndex < 0) then {
        _questId
    } else {
        (RPG_questDefinitions select _definitionIndex) select 1
    };
};
if ((count _operationName) > 18) then {
    _operationName = format ["%1...", _operationName select [0, 15]];
};
(_display displayCtrl 9109) ctrlSetText _operationName;
