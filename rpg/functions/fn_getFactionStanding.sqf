// Client: returns [name, colour] of the standing that a faction reputation from -100 to 100 means.
params [["_reputation", 0]];

switch (true) do {
    case (_reputation >= 60): {["Allied", [0.4, 0.85, 0.45, 1]]};
    case (_reputation >= 20): {["Friendly", [0.66, 0.84, 0.45, 1]]};
    case (_reputation <= -60): {["Hostile", [0.92, 0.36, 0.28, 1]]};
    case (_reputation <= -20): {["Unfriendly", [0.95, 0.6, 0.32, 1]]};
    default {["Neutral", [0.82, 0.84, 0.74, 1]]};
}
