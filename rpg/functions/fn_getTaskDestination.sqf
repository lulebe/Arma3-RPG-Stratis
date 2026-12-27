// Server: turns a task destination into a position: a position, an object (where it is now), or
// a map marker name. Returns [] for no map marker.
params [["_destination", []]];

if (_destination isEqualType objNull) exitWith {
    if (isNull _destination) then {
        diag_log "[RPG] A task destination object does not exist.";
        []
    } else {
        getPosATL _destination
    }
};
if (_destination isEqualType "") exitWith {
    if (_destination in allMapMarkers) then {
        getMarkerPos _destination
    } else {
        diag_log format ["[RPG] Task destination marker '%1' does not exist.", _destination];
        []
    }
};
+_destination
