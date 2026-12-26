// Client: receives a merchant purchase result.
params [["_success", false], ["_message", ""]];

systemChat _message;
if (!isNull (findDisplay 9480)) then {
    [] call RPG_fnc_refreshMerchantMenu;
};
