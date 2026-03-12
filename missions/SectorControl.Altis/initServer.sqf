// Delay to give Sector modules time to initialize
waitUntil { time > 1 };

[] call DRT_sectorControl_fnc_init;

/* ======== Settings ======== */

// Array of *module* variable names - ordered in the way they must be captured
// OPFOR captures in opposite order as BLUFOR
DRT_sectorControl_sectors = [sectorBesh, sectorCresh, sectorDorn];
// Array of *synced trigger* variable names - must be same order as sectors
DRT_sectorControl_triggers = [triggerBesh, triggerCresh, sectorDorn];

// Starting sector(s) for each side
DRT_sectorControl_bluforSectors = [sectorBesh];
DRT_sectorControl_opforSectors = [sectorDorn];

DRT_sectorControl_flagTextures = createHashMapFromArray [
    [west, "\ls\core\addons\data\flags\flag_republic_ca.paa"],
    [east, "\ls\core\addons\data\flags\flag_cis_ca.paa"]
];

/* ========================== */

// Current sector that side is attacking
DRT_sectorControl_bluforTargetSector = DRT_sectorControl_opforSectors select 0;
DRT_sectorControl_opforTargetSector = DRT_sectorControl_bluforSectors select 0;

[DRT_sectorControl_sectors] call DRT_sectorControl_fnc_setupSectors;
