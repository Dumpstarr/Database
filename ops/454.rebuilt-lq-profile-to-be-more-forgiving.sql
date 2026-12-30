-- @operation: export
-- @entity: batch
-- @name: Rebuilt LQ profile to be more forgiving
-- @exportedAt: 2026-12-30T23:33:46.105Z
-- @opIds: 7055, 7056, 7061, 7064, 7065, 7066

-- --- BEGIN op 7055 ( update quality_profile "LQ 1080p" )
update "quality_profiles" set "minimum_custom_format_score" = 0 where "name" = 'LQ 1080p' and "minimum_custom_format_score" = 25;
-- --- END op 7055

-- --- BEGIN op 7056 ( update quality_profile "LQ 1080p" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'LQ 1080p'
  AND custom_format_name = 'Group Missing'
  AND arr_type = 'sonarr'
  AND score = -10000;
-- --- END op 7056

-- --- BEGIN op 7061 ( update quality_profile "LQ 1080p" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'LQ 1080p'
  AND custom_format_name = 'Group Missing'
  AND arr_type = 'radarr'
  AND score = -10000;
-- --- END op 7061

-- --- BEGIN op 7064 ( update quality_profile "LQ 1080p" )
INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'Bluray-1080p', NULL, 5, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'Bluray-1080p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'Bluray-720p', NULL, 6, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'Bluray-720p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'Bluray-2160p', NULL, 7, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'Bluray-2160p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'Bluray-576p', NULL, 8, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'Bluray-576p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'BR-DISK', NULL, 9, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'BR-DISK'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'CAM', NULL, 10, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'CAM'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'DVD-R', NULL, 11, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'DVD-R'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'DVDSCR', NULL, 12, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'DVDSCR'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'HDTV-2160p', NULL, 13, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'HDTV-2160p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'HDTV-480p', NULL, 14, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'HDTV-480p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'Raw-HD', NULL, 15, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'Raw-HD'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'REGIONAL', NULL, 16, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'REGIONAL'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'Remux-1080p', NULL, 17, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'Remux-1080p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'Remux-2160p', NULL, 18, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'Remux-2160p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'TELECINE', NULL, 19, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'TELECINE'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'TELESYNC', NULL, 20, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'TELESYNC'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'Unknown', NULL, 21, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'Unknown'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'WEBDL-2160p', NULL, 22, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'WEBDL-2160p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'WEBRip-2160p', NULL, 23, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'WEBRip-2160p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'LQ 1080p', 'WORKPRINT', NULL, 24, 0, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'LQ 1080p'
    AND quality_name = 'WORKPRINT'
    AND quality_group_name IS NULL
);

DELETE FROM quality_group_members
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '720p'
  AND (SELECT COUNT(*)
FROM quality_group_members
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '720p') = 4
  AND NOT EXISTS (
    SELECT 1
    FROM quality_group_members
    WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '720p'
      AND quality_name NOT IN ('Bluray-720p', 'HDTV-720p', 'WEBDL-720p', 'WEBRip-720p')
  )
  AND (
    NOT EXISTS (
      SELECT 1
      FROM quality_group_members
      WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '720p'
        AND NOT (
          (quality_name = 'Bluray-720p'
        AND position = 0)
      OR (quality_name = 'HDTV-720p'
        AND position = 1)
      OR (quality_name = 'WEBDL-720p'
        AND position = 2)
      OR (quality_name = 'WEBRip-720p'
        AND position = 3)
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
)
SELECT
  new_rows.quality_profile_name,
  new_rows.quality_group_name,
  new_rows.quality_name,
  new_rows.position
FROM new_rows
CROSS JOIN can_insert
WHERE ok;

DELETE FROM quality_group_members
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '1080p'
  AND (SELECT COUNT(*)
FROM quality_group_members
WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '1080p') = 4
  AND NOT EXISTS (
    SELECT 1
    FROM quality_group_members
    WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '1080p'
      AND quality_name NOT IN ('Bluray-1080p', 'HDTV-1080p', 'WEBDL-1080p', 'WEBRip-1080p')
  )
  AND (
    NOT EXISTS (
      SELECT 1
      FROM quality_group_members
      WHERE quality_profile_name = 'LQ 1080p'
  AND quality_group_name = '1080p'
        AND NOT (
          (quality_name = 'Bluray-1080p'
        AND position = 0)
      OR (quality_name = 'HDTV-1080p'
        AND position = 1)
      OR (quality_name = 'WEBDL-1080p'
        AND position = 2)
      OR (quality_name = 'WEBRip-1080p'
        AND position = 3)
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
)
SELECT
  new_rows.quality_profile_name,
  new_rows.quality_group_name,
  new_rows.quality_name,
  new_rows.position
FROM new_rows
CROSS JOIN can_insert
WHERE ok;
-- --- END op 7064

-- --- BEGIN op 7065 ( update quality_profile "LQ 1080p" )
UPDATE quality_profile_custom_formats
SET score = 5
WHERE quality_profile_name = 'LQ 1080p'
  AND custom_format_name = 'x265'
  AND arr_type = 'radarr'
  AND score = 1;
-- --- END op 7065

-- --- BEGIN op 7066 ( update quality_profile "LQ 1080p" )
UPDATE quality_profile_custom_formats
SET score = 5
WHERE quality_profile_name = 'LQ 1080p'
  AND custom_format_name = 'x265'
  AND arr_type = 'sonarr'
  AND score = 1;
-- --- END op 7066
