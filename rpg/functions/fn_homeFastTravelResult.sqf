// Client: opens/closes fast-travel feedback.
params [["_success", false], ["_message", ""]];

systemChat _message;
if (_success) then {
    [] spawn {openMap false};
};
