/*
 * Authors: DartRuffian
 * Handles a sector being captured, updates flags and markers.
 *
 * Arguments:
 * 0: Logic <OBJECT>
 * 1: Owner side <SIDE>
 * 2: Last owner side <SIDE>
 *
 * Return Value:
 * Return description <NONE>
 *
 * Example:
 * [_logic, west, east] call DRT_sectorControl_fnc_sectorCaptured
 *
 * Public: No
 */

params ["_logic", "_ownerSide", "_lastOwnerSide"];

private _flag = (_logic getVariable ["flags", []]) param [0, objNull];
if (!isNull _flag) then {
    private _texture = DRT_sectorControl_flagTextures getOrDefault [_ownerSide, ""];
    ["DRT_sectorControl_setFlagTexture", [_flag, _texture], _flag] call CBA_fnc_targetEvent;
};

private _activation = switch (_ownerSide) do {
    case west: { "WEST" };
    case east: { "EAST" };
    // case independent: { "GUER" };
    default { "NONE" }
};

// By default, only make the sector capturable by the side that owns it
// _trigger setTriggerActivation [_activation, "PRESENT", true];

// Update marker over the area
private _markers = _trigger getVariable "markers";
private _sectorArea = _markers select 0;
// _sectorArea setMarkerBrushLocal "Border";
_sectorArea setMarkerColor "ColorBlack";
