-- @operation: export
-- @entity: batch
-- @name: Added Tom and Jerry Bad Source Regex
-- @exportedAt: 2026-12-29T18:03:53.635Z
-- @opIds: 7057, 7058, 7059

-- --- BEGIN op 7057 ( create regular_expression "Tom and Jerry" )
insert into "regular_expressions" ("name", "pattern", "description", "regex101_id") values ('Tom and Jerry', '(?i)^anne[ ._-]+of[ ._-]+green[ ._-]+gables.*-(EGEN)\b', NULL, NULL);

insert into "tags" ("name") values ('Banned') on conflict ("name") do nothing;

INSERT INTO regular_expression_tags (regular_expression_name, tag_name) VALUES ('Tom and Jerry', 'Banned');

insert into "tags" ("name") values ('Custom') on conflict ("name") do nothing;

INSERT INTO regular_expression_tags (regular_expression_name, tag_name) VALUES ('Tom and Jerry', 'Custom');
-- --- END op 7057

-- --- BEGIN op 7058 ( update regular_expression "Tom and Jerry" )
update "regular_expressions" set "pattern" = '(?i)^tom[ ._-]+and[ ._-]+jerry[ ._-]+the[ ._-]+golden[ ._-]+era[ ._-]+anthology.*\b' where "name" = 'Tom and Jerry' and "pattern" = '(?i)^anne[ ._-]+of[ ._-]+green[ ._-]+gables.*-(EGEN)\b';
-- --- END op 7058

-- --- BEGIN op 7059 ( update custom_format "Bad Source" )
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required)
VALUES ('Bad Source', 'Tom and Jerry', 'release_title', 'sonarr', 0, 0);

INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('Bad Source', 'Tom and Jerry', 'Tom and Jerry');
-- --- END op 7059
