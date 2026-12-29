// Server: a civilian says one of the job lines of RPG_civilianVoiceLines (rpg\config\civilians.sqf),
// with the voice file audio\civilian\<id>.ogg if it exists (none for RPG_civilianUnvoicedLines). Waits like RPG_fnc_dialogueSay.
//   [_civilian, "decline"] call RPG_fnc_civilianSay
params [["_speaker", objNull], ["_lineId", ""], ["_soundSource", objNull]];

if (!isServer) exitWith {};
(RPG_civilianVoiceLines get _lineId) params ["_text", "_seconds"];
private _sound = "";
if !(_lineId in RPG_civilianUnvoicedLines) then {
    _sound = format ["audio\civilian\%1.ogg", _lineId];
};
[
    _speaker,
    format [_text, RPG_civilianQuestDonateAmount],
    _sound,
    _seconds,
    _soundSource
] call RPG_fnc_dialogueSay;
