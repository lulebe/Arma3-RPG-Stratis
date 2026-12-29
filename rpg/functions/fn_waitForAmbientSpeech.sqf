// Server, scheduled: waits until a speech of RPG_fnc_registerAmbientSpeech is over. Returns false
// when the speaker died or was deleted instead.
//   [_pastor] call RPG_fnc_waitForAmbientSpeech;
params [["_speaker", objNull]];

if (!isServer || {!canSuspend}) exitWith {
    diag_log "[RPG] waitForAmbientSpeech must run in scheduled server code.";
    false
};

waitUntil {
    sleep 0.5;
    !alive _speaker || {isNil {_speaker getVariable "RPG_ambientSpeech"}}
};
alive _speaker
