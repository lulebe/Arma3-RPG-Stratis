// Server: adds a map marker that disappears with its runtime civilian quest: a dot with a text, or with a
// _radius the circle of a search area.
params ["_questId", "_position", ["_text", ""], ["_radius", 0]];

private _markers = (RPG_runtimeQuestAssets get format ["%1:runtime", _questId]) select 5;
private _marker = createMarkerLocal [format ["RPG_%1_%2", _questId, count _markers], _position];
if (_radius > 0) then {
    _marker setMarkerShapeLocal "ELLIPSE";
    _marker setMarkerSizeLocal [_radius, _radius];
    _marker setMarkerBrushLocal "FDiagonal";
} else {
    _marker setMarkerTypeLocal "mil_dot";
    _marker setMarkerTextLocal _text;
};
_markers pushBack _marker;
// The last command is global and sends the whole marker, also to players who join later.
_marker setMarkerColor "ColorYellow";
