// Server: starts a conversation between a player and an object. Used by the
// "Interact" option that RPG_fnc_addDialogueTopic adds. The conversation always begins
// with a menu of the NPC's currently available topics. In the first conversation with any player, the
// NPC says their introduction (RPG_fnc_npcIntroduction) before it. Otherwise, if the topics are only
// shop and training topics, the NPC says a random line of RPG_greetingLines.
params [["_npc", objNull], ["_player", objNull]];

if (!isServer || {isNull _npc} || {isNull _player}) exitWith {};

private _notice = {
    params ["_text"];
    ["notice", [_text]] remoteExecCall ["RPG_fnc_dialogueClientEvent", _player];
};
if (
    (_npc getVariable ["RPG_dialogueSession", 0]) isEqualType createHashMap ||
    {(_player getVariable ["RPG_dialogueSession", 0]) isEqualType createHashMap}
) exitWith {
    ["They are busy talking right now."] call _notice;
};
if ((_npc getVariable ["RPG_dialogueTopics", []]) isEqualTo []) exitWith {};

private _session = createHashMapFromArray [
    ["player", _player],
    ["npc", _npc],
    ["ended", false],
    ["options", []]
];
_npc setVariable ["RPG_dialogueSession", _session];
_player setVariable ["RPG_dialogueSession", _session];
[_npc, true, _player] call RPG_fnc_protectDialogueUnit;
[_player, true] call RPG_fnc_protectDialogueUnit;
if (!isNull group _npc) then {
    _npc doWatch _player;
};
["open", [_player, [_npc] call RPG_fnc_getDialogueName]] call RPG_fnc_dialogueBroadcast;

private _introduction = _npc getVariable ["RPG_npcIntroduction", []];
if (_introduction isNotEqualTo []) then {
    private _name = [_npc] call RPG_fnc_getDialogueName;
    if (_name in RPG_metNpcs) then {
        _introduction = [];
    } else {
        RPG_metNpcs pushBack _name;
        call RPG_fnc_queueCampaignSave;
    };
};
[_npc, true] call RPG_fnc_updateNpcMarker;

private _thread = [_npc, _player, _session, _introduction] spawn {
    params ["_npc", "_player", "_session", "_introduction"];

    {([_npc] + _x) call RPG_fnc_dialogueSay} forEach _introduction;

    private _lastTopicIds = ["merchant:vehicles", "merchant:gear", "train"];
    private _isFirstMenu = true;
    while {!(_session get "ended")} do {
        private _available = (_npc getVariable ["RPG_dialogueTopics", []]) select {
            _x params ["", "", "", "_args", "_condition"];
            ([_npc, _player, _args] call _condition) isEqualTo true
        };
        if (_available isEqualTo []) exitWith {
            [_npc, "I have nothing to say to you right now."] call RPG_fnc_dialogueSay;
        };

        // Shop and training topics come last, just before "Goodbye".
        _available = (_available select {!((_x select 0) in _lastTopicIds)}) +
            (_available select {(_x select 0) in _lastTopicIds});

        // Without a prompt, the introduction or greeting stays above the options.
        private _hasIntroduced = _isFirstMenu && {_introduction isNotEqualTo []};
        private _prompt = ["What do you want to talk about?", ""] select _hasIntroduced;
        if (_isFirstMenu && {!_hasIntroduced} && {(_available findIf {!((_x select 0) in _lastTopicIds)}) < 0}) then {
            (selectRandom RPG_greetingLines) params ["_lineId", "_text"];
            private _name = [_npc] call RPG_fnc_getDialogueName;
            private _nameSum = 0;
            {_nameSum = _nameSum + _x} forEach toArray _name;
            private _voice = RPG_greetingVoices getOrDefault [_name, _nameSum % RPG_greetingVoiceCount + 1];
            [_npc, _text, format ["audio\greetings\voice%1\%2.ogg", _voice, _lineId]] call RPG_fnc_dialogueSay;
            _prompt = "";
        };
        _isFirstMenu = false;

        private _options = _available apply {[_x select 0, _x select 1]};
        _options pushBack ([] call RPG_fnc_dialogueEndOption);
        private _picked = [_player, _options, _prompt] call RPG_fnc_dialogueAsk;
        if (_picked isEqualTo "") exitWith {};

        private _topic = _available select (_available findIf {(_x select 0) isEqualTo _picked});
        private _handler = _topic select 2;
        if (_handler isEqualType []) then {
            [_npc, _player, _handler, _topic select 3] call RPG_fnc_dialogueTree;
        } else {
            [_npc, _player, _topic select 3] call _handler;
        };
    };

    [_session] call RPG_fnc_endDialogue;
};
_session set ["thread", _thread];

// Watchdog: only for participants that vanish or die (the dialogue cannot continue then).
[_npc, _player, _session] spawn {
    params ["_npc", "_player", "_session"];
    while {!(_session get "ended")} do {
        sleep 0.5;
        if (
            isNull _npc || {!alive _npc} || {isNull _player} || {!alive _player} 
        ) exitWith {
            [_session, true] call RPG_fnc_endDialogue;
        };
    };
};
