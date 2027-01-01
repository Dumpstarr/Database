-- @operation: export
-- @entity: batch
-- @name: Set LQ min score to 25
-- @exportedAt: 2027-01-01T21:37:08.438Z
-- @opIds: 7079

-- --- BEGIN op 7079 ( update quality_profile "LQ 1080p" )
update "quality_profiles" set "minimum_custom_format_score" = 25 where "name" = 'LQ 1080p' and "minimum_custom_format_score" = 1;
-- --- END op 7079
