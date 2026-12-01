params ["_map"];

(keys _map) apply {
    [_x, _map get _x]
}
