// Turns an NPC smoothly towards the player they talk to, and back to their old direction once that
// player has walked away. Spawned by RPG_fnc_protectDialogueUnit where the NPC is local.
// It rotates the NPC in small setDir steps, so it does not depend on their AI (agents, disabled AI).
// Left alone: NPCs in a vehicle, attached to something, in a sitting animation, or with the
// variable RPG_noDialogueTurn set to true.
params ["_npc", "_player"];

if (
    _npc getVariable ["RPG_noDialogueTurn", false] ||
    {!isNull objectParent _npc} ||
    {!isNull attachedTo _npc} ||
    {"sit" in toLowerANSI animationState _npc}
) exitWith {};

private _turnTo = {
    params ["_direction"];
    private _from = getDir _npc;
    // The shorter way round, from -180 to 180.
    private _angle = ((_direction - _from + 540) % 360) - 180;
    if (abs _angle < 5) exitWith {};

    private _duration = 0.3 + (abs _angle) / RPG_dialogueTurnSpeed;
    private _startTime = time;
    private _progress = 0;
    while {_progress < 1 && {alive _npc}} do {
        sleep 0.01;
        _progress = ((time - _startTime) / _duration) min 1;
        // Starts and stops gently.
        private _eased = _progress * _progress * (3 - 2 * _progress);
        _npc setDir ((_from + _angle * _eased + 360) % 360);
    };
};

// Still set if a player starts a new conversation before the NPC has turned back.
private _homeDirection = _npc getVariable ["RPG_dialogueHomeDirection", getDir _npc];
_npc setVariable ["RPG_dialogueHomeDirection", _homeDirection];

// Repeated, because the AI of grouped units may turn them away again.
while {alive _npc && {alive _player} && {_npc getVariable ["RPG_dialogueProtected", false]}} do {
    [_npc getDir _player] call _turnTo;
    sleep 0.5;
};

// An NPC who walks on after the conversation keeps their new direction.
private _position = getPosASL _npc;
waitUntil {
    sleep 1;
    !alive _npc ||
    {!alive _player} ||
    {(_npc distance _player) > RPG_dialogueTurnBackDistance} ||
    {(getPosASL _npc) distance _position > 1}
};
if (alive _npc && {(getPosASL _npc) distance _position <= 1}) then {
    [_homeDirection] call _turnTo;
};
_npc setVariable ["RPG_dialogueHomeDirection", nil];
