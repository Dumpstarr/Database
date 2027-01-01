-- @operation: export
-- @entity: batch
-- @name: Revert Blu-ray removal on LQ
-- @exportedAt: 2027-01-01T21:28:50.292Z
-- @opIds: 7075, 7076, 7077

-- --- BEGIN op 7075 ( update quality_profile "LQ 1080p" )
update "quality_profiles" set "minimum_custom_format_score" = 25 where "name" = 'LQ 1080p' and "minimum_custom_format_score" = 0;
-- --- END op 7075

-- --- BEGIN op 7076 ( update quality_profile "LQ 1080p" )
DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'Bluray-1080p'
  AND quality_group_name IS NULL
  AND position = 5
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'Bluray-720p'
  AND quality_group_name IS NULL
  AND position = 6
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_group_members
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '720p'
  AND (SELECT COUNT(*)
FROM quality_group_members
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '720p') = 3
  AND NOT EXISTS (
    SELECT 1
    FROM quality_group_members
    WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '720p'
      AND quality_name NOT IN ('HDTV-720p', 'WEBDL-720p', 'WEBRip-720p')
  )
  AND (
    NOT EXISTS (
      SELECT 1
      FROM quality_group_members
      WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '720p'
        AND NOT (
          (quality_name = 'HDTV-720p'
        AND position = 0)
      OR (quality_name = 'WEBDL-720p'
        AND position = 1)
      OR (quality_name = 'WEBRip-720p'
        AND position = 2)
        )
    )
    OR NOT EXISTS (
      SELECT 1
      FROM quality_group_members
      WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '720p'
        AND position != 0
    )
  );

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
WITH can_insert AS (
  SELECT (
    SELECT COUNT(*)
    FROM quality_group_members
    WHERE quality_profile_name = 'LQ 1080p'
      AND quality_group_name = '720p'
  ) = 0 AS ok
),
new_rows AS (
SELECT 'LQ 1080p' AS quality_profile_name, '720p' AS quality_group_name, 'HDTV-720p' AS quality_name, 0 AS position
UNION ALL
SELECT 'LQ 1080p' AS quality_profile_name, '720p' AS quality_group_name, 'WEBDL-720p' AS quality_name, 1 AS position
UNION ALL
SELECT 'LQ 1080p' AS quality_profile_name, '720p' AS quality_group_name, 'WEBRip-720p' AS quality_name, 2 AS position
UNION ALL
SELECT 'LQ 1080p' AS quality_profile_name, '720p' AS quality_group_name, 'Bluray-720p' AS quality_name, 3 AS position
)
SELECT
  new_rows.quality_profile_name,
  new_rows.quality_group_name,
  new_rows.quality_name,
  new_rows.position
FROM new_rows
CROSS JOIN can_insert
WHERE ok;

UPDATE quality_profile_qualities
SET position = 5
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'Bluray-2160p'
  AND quality_group_name IS NULL
  AND position = 7
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 6
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'Bluray-576p'
  AND quality_group_name IS NULL
  AND position = 8
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 7
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'BR-DISK'
  AND quality_group_name IS NULL
  AND position = 9
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 8
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'CAM'
  AND quality_group_name IS NULL
  AND position = 10
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 9
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'DVD-R'
  AND quality_group_name IS NULL
  AND position = 11
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 10
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'DVDSCR'
  AND quality_group_name IS NULL
  AND position = 12
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 11
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'HDTV-2160p'
  AND quality_group_name IS NULL
  AND position = 13
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 12
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'HDTV-480p'
  AND quality_group_name IS NULL
  AND position = 14
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 13
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'Raw-HD'
  AND quality_group_name IS NULL
  AND position = 15
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 14
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'REGIONAL'
  AND quality_group_name IS NULL
  AND position = 16
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 15
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'Remux-1080p'
  AND quality_group_name IS NULL
  AND position = 17
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 16
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'Remux-2160p'
  AND quality_group_name IS NULL
  AND position = 18
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 17
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'TELECINE'
  AND quality_group_name IS NULL
  AND position = 19
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 18
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'TELESYNC'
  AND quality_group_name IS NULL
  AND position = 20
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 19
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'Unknown'
  AND quality_group_name IS NULL
  AND position = 21
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 20
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'WEBDL-2160p'
  AND quality_group_name IS NULL
  AND position = 22
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 21
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'WEBRip-2160p'
  AND quality_group_name IS NULL
  AND position = 23
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 22
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_name = 'WORKPRINT'
  AND quality_group_name IS NULL
  AND position = 24
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_group_members
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '1080p'
  AND (SELECT COUNT(*)
FROM quality_group_members
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '1080p') = 3
  AND NOT EXISTS (
    SELECT 1
    FROM quality_group_members
    WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '1080p'
      AND quality_name NOT IN ('HDTV-1080p', 'WEBDL-1080p', 'WEBRip-1080p')
  )
  AND (
    NOT EXISTS (
      SELECT 1
      FROM quality_group_members
      WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '1080p'
        AND NOT (
          (quality_name = 'HDTV-1080p'
        AND position = 0)
      OR (quality_name = 'WEBDL-1080p'
        AND position = 1)
      OR (quality_name = 'WEBRip-1080p'
        AND position = 2)
        )
    )
    OR NOT EXISTS (
      SELECT 1
      FROM quality_group_members
      WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '1080p'
        AND position != 0
    )
  );

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
WITH can_insert AS (
  SELECT (
    SELECT COUNT(*)
    FROM quality_group_members
    WHERE quality_profile_name = 'LQ 1080p'
      AND quality_group_name = '1080p'
  ) = 0 AS ok
),
new_rows AS (
SELECT 'LQ 1080p' AS quality_profile_name, '1080p' AS quality_group_name, 'HDTV-1080p' AS quality_name, 0 AS position
UNION ALL
SELECT 'LQ 1080p' AS quality_profile_name, '1080p' AS quality_group_name, 'WEBDL-1080p' AS quality_name, 1 AS position
UNION ALL
SELECT 'LQ 1080p' AS quality_profile_name, '1080p' AS quality_group_name, 'WEBRip-1080p' AS quality_name, 2 AS position
UNION ALL
SELECT 'LQ 1080p' AS quality_profile_name, '1080p' AS quality_group_name, 'Bluray-1080p' AS quality_name, 3 AS position
)
SELECT
  new_rows.quality_profile_name,
  new_rows.quality_group_name,
  new_rows.quality_name,
  new_rows.position
FROM new_rows
CROSS JOIN can_insert
WHERE ok;
-- --- END op 7076

-- --- BEGIN op 7077 ( update quality_profile "LQ 1080p" )
update "quality_profiles" set "minimum_custom_format_score" = 1 where "name" = 'LQ 1080p' and "minimum_custom_format_score" = 25;
-- --- END op 7077
