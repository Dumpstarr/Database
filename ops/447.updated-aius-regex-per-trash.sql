-- @operation: export
-- @entity: batch
-- @name: Updated AIUS Regex per TRaSH
-- @exportedAt: 2026-12-14T21:47:30.467Z
-- @opIds: 6882

-- --- BEGIN op 6882 ( update regular_expression "AIUS" )
update "regular_expressions" set "pattern" = '\b(AIU(P|S|PS))\b' where "name" = 'AIUS' and "pattern" = '\b(AIUS)\b';
-- --- END op 6882
