// Client: the dialogue window closed. If the server did not close it (RPG_dialogueOpen
// is still set), ask the server to rebuild it: a dialogue can only end through
// its own options or the server.
if (uiNamespace getVariable ["RPG_dialogueOpen", false]) then {
    [] spawn {
        sleep 0.1;
        if (uiNamespace getVariable ["RPG_dialogueOpen", false] && {isNull findDisplay 8470}) then {
            ["__resync"] call RPG_fnc_dialogueSendChoice;
        };
    };
};
