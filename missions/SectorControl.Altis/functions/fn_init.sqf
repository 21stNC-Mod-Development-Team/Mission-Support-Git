/*
 * Authors: DartRuffian
 * Common setup code for server and clients.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * [] call DRT_sectorControl_fnc_init
 *
 * Public: No
 */

["DRT_sectorControl_setFlagTexture", {
	params ["_flag", "_texture"];
	_flag setFlagTexture _texture;
}] call CBA_fnc_addEventHandler;
