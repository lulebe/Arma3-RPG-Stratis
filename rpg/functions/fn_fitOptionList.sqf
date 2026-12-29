// Client: makes a list of answers, and the panel behind it, as high as its rows. The dialog defines both
// for 5 rows; with more rows the list scrolls.
params [["_list", controlNull], ["_panel", controlNull], ["_rows", 5]];

private _listHeight = _list getVariable ["RPG_fullHeight", (ctrlPosition _list) select 3];
private _panelHeight = _panel getVariable ["RPG_fullHeight", (ctrlPosition _panel) select 3];
_list setVariable ["RPG_fullHeight", _listHeight];
_panel setVariable ["RPG_fullHeight", _panelHeight];

private _height = _listHeight * ((_rows min 5) / 5);
_list ctrlSetPositionH _height;
_panel ctrlSetPositionH (_panelHeight - _listHeight + _height);
{_x ctrlCommit 0} forEach [_list, _panel];
