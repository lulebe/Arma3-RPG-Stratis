params [["_page", "overview"]];

if !(_page in ["overview", "quests", "character", "factions", "journal", "money"]) exitWith {};
uiNamespace setVariable ["RPG_selectedPage", _page];
[] call RPG_fnc_refreshRpgMenu;
