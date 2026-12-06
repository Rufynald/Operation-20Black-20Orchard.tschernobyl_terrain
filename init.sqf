["diw_hide", {
    params ["_victim", "_zeus", "_hide"];
    if (isServer) then {
        _zeus hideObjectGlobal _hide;
    };
    if (_hide && hasInterface && {player in [_zeus, _victim]}) then {
        [{
            _this hideObjectGlobal false;
        }, _zeus, 0.5] call CBA_fnc_waitAndExecute;
    };
}] call CBA_fnc_addEventHandler;

if (hasInterface) then {
    ["My fuckery", "Toggle visibility", {
        params ["_pos", ["_obj", objNull]];
        if (isNull _obj || {!isPlayer _obj || _obj isEqualTo player}) exitWith {
            ["ERROR: Drop the module on a player and is not yourself"] call zen_common_fnc_showMessage
        };
        private _toggle = !(_obj getVariable ["diw_isBeingFuckedWith", false]);
        ["diw_hide", [_obj, player, _toggle]] call CBA_fnc_globalEvent;
        _obj setVariable ["diw_isBeingFuckedWith", _toggle];
        if (_toggle) then {
            ["HINT: Only this player can see you now!"] call zen_common_fnc_showMessage
        } else {
            ["HINT: You can be seen by everyone again!"] call zen_common_fnc_showMessage
        };
    }] call zen_custom_modules_fnc_register;
};