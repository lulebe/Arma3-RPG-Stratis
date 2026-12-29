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
    _nameText setAttributes ["color", "#F2D98C", "font", "RobotoCondensedBold"];
    _control ctrlSetStructuredText composeText [_nameText, text ":  ", text _line];
    _control ctrlSetBackgroundColor [0.035, 0.055, 0.05, 0.85];
    _control ctrlShow true;

    private _token = (uiNamespace getVariable ["RPG_dialogueSubtitleToken", 0]) + 1;
    uiNamespace setVariable ["RPG_dialogueSubtitleToken", _token];
    [_token, _seconds + 1] spawn {
        params ["_token", "_seconds"];
        sleep _seconds;
        if ((uiNamespace getVariable ["RPG_dialogueSubtitleToken", 0]) isEqualTo _token) then {
            private _control = (uiNamespace getVariable ["RPG_HUDDisplay", displayNull]) displayCtrl 9120;
            _control ctrlShow false;
        };
    };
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
        (_display displayCtrl 9401) ctrlSetText _npcName;
        (_display displayCtrl 9402) ctrlSetStructuredText (text "");
        lbClear (_display displayCtrl 9403);
    };
    case "line": {
        _data params ["_initiator", "_speaker", "_name", "_line", "_sound", "_seconds"];
        if (_sound isNotEqualTo "" && {!isNull _speaker}) then {
            // Every client gets this event, so each one plays the file only for itself (last argument).
            playSound3D [getMissionPath _sound, _speaker, false, getPosASL _speaker, 3, 1, 60, 0, true];
        };
        if (player isEqualTo _initiator && {!isNull _display}) then {
            (_display displayCtrl 9401) ctrlSetText _name;
            (_display displayCtrl 9402) ctrlSetStructuredText (text _line);
            lbClear (_display displayCtrl 9403);
        } else {
            [_name, _line, _seconds] call _showSubtitle;
        };
    };
    case "choices": {
        _data params ["_initiator", "_prompt", "_options"];
        if (player isNotEqualTo _initiator || {isNull _display}) exitWith {};
        if (_prompt isNotEqualTo "") then {
            (_display displayCtrl 9401) ctrlSetText name player;
            (_display displayCtrl 9402) ctrlSetStructuredText (text _prompt);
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
            if (!_enabled) then {
                _list lbSetColor [_row, [0.5, 0.53, 0.51, 0.7]];
            };
        } forEach _options;
        _list lbSetCurSel -1;
    };
    case "answer": {
        _data params ["_initiator", "_label"];
        if (player isEqualTo _initiator && {!isNull _display}) then {
            (_display displayCtrl 9401) ctrlSetText name player;
            (_display displayCtrl 9402) ctrlSetStructuredText (text _label);
            lbClear (_display displayCtrl 9403);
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
        _data params ["_speaker", "_name", "_line", "_sound", "_distance"];
        // systemChat instead of globalChat: it needs no group or radio, so it works for agents and
        // objects, and it shows RPG_dialogueName instead of the engine's name.
        systemChat format ["%1: %2", _name, _line];
        if (_sound isEqualTo "" || {isNull _speaker}) exitWith {};
        // Audible beyond _distance, so that the voice is still clear there and fades out after it.
        private _soundId = playSound3D [
            getMissionPath _sound, _speaker, false, getPosASL _speaker, 3, 1, _distance * 3, 0, true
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
        systemChat _text;
    };
};
