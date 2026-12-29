// Client: returns [icon, colour] that show a quest or task state in the Campaign Hub.
params [["_state", ""]];

switch (_state) do {
    case "active": {["rpg\ui\images\state_active_ca.paa", [0.95, 0.68, 0.27, 1]]};
    case "assigned": {["rpg\ui\images\state_objective_ca.paa", [0.45, 0.72, 0.92, 1]]};
    case "completed";
    case "succeeded": {["rpg\ui\images\state_completed_ca.paa", [0.52, 0.84, 0.5, 1]]};
    case "failed": {["rpg\ui\images\state_failed_ca.paa", [0.92, 0.42, 0.34, 1]]};
    default {["rpg\ui\images\state_canceled_ca.paa", [0.6, 0.66, 0.62, 1]]};
}
