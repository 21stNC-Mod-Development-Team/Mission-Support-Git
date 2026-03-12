/*
 * Authors: DartRuffian
 * Initial setup for sectors, creates markers and sets them to be non-capturable.
 *
 * Arguments:
 * 0: Array of sector modules <ARRAY>
 *
 * Return Value:
 * None
 *
 * Example:
 * [sectorA, sectorB, sectorC] call DRT_sectorControl_fnc_sectorCaptured
 *
 * Public: No
 */

params ["_sectors"];

{
    private _trigger = (_x getVariable "areas") select 0;

    // Move sector name marker up so we can fit the Attack / Defend marker
    private _sectorName = (_trigger getVariable "markers") select 2;
    _sectorName setMarkerPos (getPos _trigger vectorAdd [1, 6, 0]);

    // Manually call to update flags, markers, etc.
    private _owner = _x getVariable ["owner", sideUnknown];
    [_x, _owner, sideUnknown] call DRT_sectorControl_fnc_sectorCaptured;
    [_x, "ownerChanged", { call DRT_sectorControl_fnc_sectorCaptured }] call BIS_fnc_addScriptedEventHandler;
} forEach _sectors;
