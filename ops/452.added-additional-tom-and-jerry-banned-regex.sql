-- @operation: export
-- @entity: batch
-- @name: Added additional Tom and Jerry banned regex
-- @exportedAt: 2026-12-30T23:32:05.420Z
-- @opIds: 7062

-- --- BEGIN op 7062 ( update regular_expression "Tom and Jerry" )
update "regular_expressions" set "pattern" = '(?i)^(?:tom[ ._-]+and[ ._-]+jerry[ ._-]+the[ ._-]+golden[ ._-]+era[ ._-]+anthology|tom[ ._-]+and[ ._-]+jerry[ ._-]+hanna[ ._-]+barbera).*\b' where "name" = 'Tom and Jerry' and "pattern" = '(?i)^tom[ ._-]+and[ ._-]+jerry[ ._-]+the[ ._-]+golden[ ._-]+era[ ._-]+anthology.*\b';
-- --- END op 7062
