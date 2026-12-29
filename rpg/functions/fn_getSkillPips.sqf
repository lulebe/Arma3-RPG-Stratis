// Client: returns structured text with one mark per rank of a skill; the learned ranks are filled.
params [["_rank", 0], ["_maxRank", 1]];

private _pips = [];
for "_index" from 1 to _maxRank do {
    private _isLearned = _index <= _rank;
    private _pip = image (["rpg\ui\images\pip_empty_ca.paa", "rpg\ui\images\pip_ca.paa"] select _isLearned);
    _pip setAttributes ["color", ["#6B7A70", "#F2AD45"] select _isLearned];
    _pips pushBack _pip;
};
composeText _pips
