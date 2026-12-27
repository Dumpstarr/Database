-- @operation: export
-- @entity: batch
-- @name: Add CHORTLE to WEB Tier 02
-- @exportedAt: 2026-12-27T11:49:45.461Z
-- @opIds: 7052

-- --- BEGIN op 7052 ( update regular_expression "TRaSH WEB Tier 02 (Radarr)" )
update "regular_expressions" set "pattern" = '^(CHORTLE|dB|Flights|MiU|monkee|MZABI|PHOENiX|playWEB|SbR|SMURF|TOMMY|XEBEC|4KBEC|CEBEX)$' where "name" = 'TRaSH WEB Tier 02 (Radarr)' and "pattern" = '^(dB|Flights|MiU|monkee|MZABI|PHOENiX|playWEB|SbR|SMURF|TOMMY|XEBEC|4KBEC|CEBEX)$';
-- --- END op 7052
