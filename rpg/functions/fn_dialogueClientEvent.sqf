// Client: handles dialogue UI events sent by the server (RPG_fnc_dialogueBroadcast).
// The player in the conversation gets the dialogue window; everyone else sees
// subtitles. Voice files play for everyone. "ambient" lines go only to nearby players, as chat.
params [["_event", ""], ["_data", []]];

if (!hasInterface) exitWith {};
if (remoteExecutedOwner > 0 && {remoteExecutedOwner isNotEqualTo 2}) exitWith {};

private _showSubtitle = {
    params ["_name", "_line", "_seconds"];

    private _hud = uiNamespace getVariable ["RPG_HUDDisplay", displayNull];
    private _control = _hud displayCtrl 9120;
    if (isNull _control) exitWith {};
    private _nameText = text _name;
    _nameText setAttributes ["color", "#FAC761", "font", "RobotoCondensedBold"];
    _control ctrlSetStructuredText composeText [_nameText, lineBreak, text _line];

    // The panel grows upwards with the text, from the lower edge it has in hud.hpp.
    private _panels = [9125, 9124] apply {_hud displayCtrl _x};
    (ctrlPosition (_panels select 0)) params ["", "_panelY", "", "_panelHeight"];
    private _bottom = _panelY + _panelHeight;
    private _textHeight = ctrlTextHeight _control;
    private _margin = _textHeight * 0.1;
    _control ctrlSetPositionY (_bottom - _margin - _textHeight);
    _control ctrlSetPositionH _textHeight;
    _control ctrlCommit 0;
    {
        _x ctrlSetPositionY (_bottom - _textHeight - 2 * _margin);
        _x ctrlSetPositionH (_textHeight + 2 * _margin);
        _x ctrlCommit 0;
    } forEach _panels;
    {_x ctrlShow true} forEach (_panels + [_control]);

    private _token = (uiNamespace getVariable ["RPG_dialogueSubtitleToken", 0]) + 1;
    uiNamespace setVariable ["RPG_dialogueSubtitleToken", _token];
    [_token, _seconds + 1] spawn {
        params ["_token", "_seconds"];
        sleep _seconds;
        if ((uiNamespace getVariable ["RPG_dialogueSubtitleToken", 0]) isEqualTo _token) then {
            private _hud = uiNamespace getVariable ["RPG_HUDDisplay", displayNull];
            {(_hud displayCtrl _x) ctrlShow false} forEach [9120, 9124, 9125];
        };
    };
};
// Shows who speaks and what in the dialogue window, without answers.
private _showLine = {
    params ["_name", "_line", "_isPlayer"];
    private _icon = _display displayCtrl 9405;
    _icon ctrlSetText (["rpg\ui\images\talk_ca.paa", "rpg\ui\images\page_character_ca.paa"] select _isPlayer);
    _icon ctrlSetTextColor ([[0.95, 0.68, 0.27, 1], [0.45, 0.72, 0.92, 1]] select _isPlayer);
    (_display displayCtrl 9401) ctrlSetText _name;
    (_display displayCtrl 9402) ctrlSetStructuredText (text _line);
    lbClear (_display displayCtrl 9403);
    {(_display displayCtrl _x) ctrlShow false} forEach [9403, 9404, 9406];
};
private _getOptionIcon = {
    params ["_id"];
    switch (true) do {
        case (_id in RPG_skillIcons): {RPG_skillIcons get _id};
        case (_id isEqualTo "__end"): {"rpg\ui\images\close_ca.paa"};
        case (_id isEqualTo "train"): {"rpg\ui\images\points_ca.paa"};
        case ((_id find "merchant:") isEqualTo 0): {"rpg\ui\images\shop_ca.paa"};
        case ((_id find "quest") isEqualTo 0 || {(_id find "civilianquest") isEqualTo 0}): {
            "rpg\ui\images\page_quests_ca.paa"
        };
        default {"rpg\ui\images\talk_ca.paa"};
    }
};

private _display = findDisplay 8470;

switch (_event) do {
    case "open": {
        _data params ["_initiator", "_npcName"];
        if (player isNotEqualTo _initiator) exitWith {};
        closeDialog 0;
        uiNamespace setVariable ["RPG_dialogueOpen", true];
        createDialog "RPG_DialogueMenu";
        _display = findDisplay 8470;
        [_npcName, "", false] call _showLine;
    };
    case "line": {
        _data params ["_initiator", "_speaker", "_name", "_line", "_sound", "_seconds", "_source", ["_lineId", 0]];
        // Voice files that are not recorded yet are skipped.
        if (_sound isNotEqualTo "" && {!isNull _source} && {fileExists _sound}) then {
            // Every client gets this event, so each one plays the file only for itself (last argument).
            private _soundId = playSound3D [getMissionPath _sound, _source, false, getPosASL _source, 3, 1, 60, 0, true];
            _source setVariable ["RPG_voiceSoundId", _soundId];
        };
        if (player isEqualTo _initiator && {!isNull _display}) then {
            [_name, _line, _speaker isEqualTo player] call _showLine;
            if (_lineId > 0) then {
                uiNamespace setVariable ["RPG_dialogueSkipChoice", format ["__skip:%1", _lineId]];
                (_display displayCtrl 9406) ctrlShow true;
            };
        } else {
            uiNamespace setVariable ["RPG_dialogueSubtitleSpeaker", _speaker];
            [_name, _line, _seconds] call _showSubtitle;
        };
    };
    case "skip": {
        _data params ["_initiator", "_speaker", "_source"];
        private _soundId = _source getVariable ["RPG_voiceSoundId", -1];
        if (_soundId >= 0) then {stopSound _soundId};
        if (player isEqualTo _initiator && {!isNull _display}) then {
            (_display displayCtrl 9406) ctrlShow false;
        } else {
            if ((uiNamespace getVariable ["RPG_dialogueSubtitleSpeaker", objNull]) isEqualTo _speaker) then {
                private _hud = uiNamespace getVariable ["RPG_HUDDisplay", displayNull];
                {(_hud displayCtrl _x) ctrlShow false} forEach [9120, 9124, 9125];
            };
        };
    };
    case "choices": {
        _data params ["_initiator", "_prompt", "_options"];
        if (player isNotEqualTo _initiator || {isNull _display}) exitWith {};
        (_display displayCtrl 9406) ctrlShow false;
        if (_prompt isNotEqualTo "") then {
            [name player, _prompt, true] call _showLine;
        };
        private _list = _display displayCtrl 9403;
        lbClear _list;
        {
            _x params ["_id", "_label", "_enabled", "_tooltip"];
            private _row = _list lbAdd format ["%1.  %2", _forEachIndex + 1, _label];
            _list lbSetData [_row, _id];
            _list lbSetValue [_row, [0, 1] select _enabled];
            if (_tooltip isNotEqualTo "") then {
                _list lbSetTooltip [_row, _tooltip];
            };
            private _icon = if (_enabled) then {[_id] call _getOptionIcon} else {"rpg\ui\images\lock_ca.paa"};
            private _color = [[0.5, 0.53, 0.51, 0.7], [0.95, 0.68, 0.27, 1]] select _enabled;
            _list lbSetPicture [_row, _icon];
            _list lbSetPictureColor [_row, _color];
            _list lbSetPictureColorSelected [_row, _color];
            if (!_enabled) then {
                _list lbSetColor [_row, _color];
            };
        } forEach _options;
        [_list, _display displayCtrl 9404, count _options] call RPG_fnc_fitOptionList;
        {(_display displayCtrl _x) ctrlShow true} forEach [9403, 9404];
        ctrlSetFocus _list;
        _list lbSetCurSel -1;
    };
    case "answer": {
        _data params ["_initiator", "_label"];
        if (player isEqualTo _initiator && {!isNull _display}) then {
            [name player, _label, true] call _showLine;
        } else {
            [name _initiator, _label, 3] call _showSubtitle;
        };
    };
    case "close": {
        _data params ["_initiator"];
        if (player isEqualTo _initiator && {!isNull _display}) then {
            uiNamespace setVariable ["RPG_dialogueOpen", false];
            closeDialog 0;
        };
    };
    case "ambient": {
        // _offset: seconds since the line began, for players who came near later.
        _data params ["_speaker", "_name", "_line", "_sound", "_distance", "_offset"];
        // systemChat instead of globalChat: it needs no group or radio, so it works for agents and
        // objects, and it shows RPG_dialogueName instead of the engine's name.
        systemChat format ["%1: %2", _name, _line];
        if (_sound isEqualTo "" || {isNull _speaker}) exitWith {};
        // Audible beyond _distance, so that the voice is still clear there and fades out after it.
        private _soundId = playSound3D [
            getMissionPath _sound, _speaker, false, getPosASL _speaker, 3, 1, _distance * 3, _offset, true
        ];
        [_speaker, _soundId] spawn {
            params ["_speaker", "_soundId"];
            waitUntil {
                sleep 0.25;
                !alive _speaker || {soundParams _soundId isEqualTo []}
            };
            if (!alive _speaker) then {stopSound _soundId};
        };
    };
    case "notice": {
        _data params ["_text"];
        ["NOT NOW", _text, "rpg\ui\images\talk_ca.paa"] call RPG_fnc_showNotice;
    };
};
