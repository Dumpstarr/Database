-- @operation: export
-- @entity: batch
-- @name: Rebuilt the Movies 1080 HQ profile
-- @exportedAt: 2026-12-17T15:55:20.790Z
-- @opIds: 6972, 6973, 6974, 6975, 6976, 6977, 6978, 6979, 6980, 6981, 6982, 6983, 6984, 6985, 6986, 6987, 6988, 6989, 6990, 6991, 6992, 6993, 6994, 6995, 6996, 6997, 6998, 6999, 7000, 7001, 7002, 7003, 7004, 7005, 7006, 7007, 7008, 7009, 7010, 7011, 7012, 7013, 7014, 7015, 7016, 7017, 7018, 7019, 7020, 7021, 7022, 7023, 7024

-- --- BEGIN op 6972 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'BHDStudio'
  AND arr_type = 'radarr'
  AND score = 450;
-- --- END op 6972

-- --- BEGIN op 6973 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'Dolby Vision'
  AND arr_type = 'radarr'
  AND score = 100;
-- --- END op 6973

-- --- BEGIN op 6974 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'Dolby Vision (No HDR Fallback)'
  AND arr_type = 'radarr'
  AND score = -10000;
-- --- END op 6974

-- --- BEGIN op 6975 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'Fake HDR'
  AND arr_type = 'radarr'
  AND score = -10000;
-- --- END op 6975

-- --- BEGIN op 6976 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'hallowed'
  AND arr_type = 'radarr'
  AND score = 500;
-- --- END op 6976

-- --- BEGIN op 6977 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'HDR'
  AND arr_type = 'radarr'
  AND score = 200;
-- --- END op 6977

-- --- BEGIN op 6978 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'TheFarm'
  AND arr_type = 'radarr'
  AND score = 1;
-- --- END op 6978

-- --- BEGIN op 6979 ( update quality_profile "Movies 1080p HQ" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies 1080p HQ', 'HD Bluray Tier 01', 'radarr', 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND custom_format_name = 'HD Bluray Tier 01'
    AND arr_type = 'radarr'
);
-- --- END op 6979

-- --- BEGIN op 6980 ( update quality_profile "Movies 1080p HQ" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies 1080p HQ', 'HD Bluray Tier 02', 'radarr', 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND custom_format_name = 'HD Bluray Tier 02'
    AND arr_type = 'radarr'
);
-- --- END op 6980

-- --- BEGIN op 6981 ( update quality_profile "Movies 1080p HQ" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies 1080p HQ', 'HD Bluray Tier 03', 'radarr', 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND custom_format_name = 'HD Bluray Tier 03'
    AND arr_type = 'radarr'
);
-- --- END op 6981

-- --- BEGIN op 6982 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 1800
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'HD Bluray Tier 01'
  AND arr_type = 'radarr'
  AND score = 0;
-- --- END op 6982

-- --- BEGIN op 6983 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 1750
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'HD Bluray Tier 02'
  AND arr_type = 'radarr'
  AND score = 0;
-- --- END op 6983

-- --- BEGIN op 6984 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 1700
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'HD Bluray Tier 03'
  AND arr_type = 'radarr'
  AND score = 0;
-- --- END op 6984

-- --- BEGIN op 6985 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_group_name = '1080p'
  AND quality_name IS NULL
  AND position = 0
  AND enabled = 1
  AND upgrade_until = 1;

DELETE FROM quality_group_members
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_group_name = '1080p'
  AND quality_name = 'Bluray-1080p';

DELETE FROM quality_group_members
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_group_name = '1080p'
  AND quality_name = 'WEBDL-1080p';

DELETE FROM quality_group_members
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_group_name = '1080p'
  AND quality_name = 'WEBRip-1080p';

DELETE FROM quality_groups
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND name = '1080p';

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'Movies 1080p HQ', 'Bluray-1080p', NULL, 0, 1, 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND quality_name = 'Bluray-1080p'
    AND quality_group_name IS NULL
);

INSERT INTO quality_groups (quality_profile_name, name)
SELECT 'Movies 1080p HQ', 'WEB-1080p'
WHERE NOT EXISTS (
  SELECT 1 FROM quality_groups
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND name = 'WEB-1080p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 1080p HQ', 'WEB-1080p', 'WEBDL-1080p', 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND quality_group_name = 'WEB-1080p'
    AND quality_name = 'WEBDL-1080p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 1080p HQ', 'WEB-1080p', 'WEBRip-1080p', 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND quality_group_name = 'WEB-1080p'
    AND quality_name = 'WEBRip-1080p'
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'Movies 1080p HQ', NULL, 'WEB-1080p', 1, 1, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND quality_name IS NULL
    AND quality_group_name = 'WEB-1080p'
);

UPDATE quality_profile_qualities
SET enabled = 1
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Bluray-720p'
  AND quality_group_name IS NULL
  AND position = 2
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 3
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_group_name = '2160p'
  AND quality_name IS NULL
  AND position = 1
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 4
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WEBDL-720p'
  AND quality_group_name IS NULL
  AND position = 3
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 5
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WEBRip-720p'
  AND quality_group_name IS NULL
  AND position = 4
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 6
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Bluray-480p'
  AND quality_group_name IS NULL
  AND position = 5
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 7
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Bluray-576p'
  AND quality_group_name IS NULL
  AND position = 6
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 8
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'BR-DISK'
  AND quality_group_name IS NULL
  AND position = 7
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 9
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'CAM'
  AND quality_group_name IS NULL
  AND position = 8
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 10
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'DVD'
  AND quality_group_name IS NULL
  AND position = 9
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 11
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'DVD-R'
  AND quality_group_name IS NULL
  AND position = 10
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 12
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'DVDSCR'
  AND quality_group_name IS NULL
  AND position = 11
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 13
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'HDTV-1080p'
  AND quality_group_name IS NULL
  AND position = 12
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 14
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'HDTV-2160p'
  AND quality_group_name IS NULL
  AND position = 13
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 15
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'HDTV-480p'
  AND quality_group_name IS NULL
  AND position = 14
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 16
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'HDTV-720p'
  AND quality_group_name IS NULL
  AND position = 15
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 17
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Raw-HD'
  AND quality_group_name IS NULL
  AND position = 16
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 18
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'REGIONAL'
  AND quality_group_name IS NULL
  AND position = 17
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 19
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Remux-1080p'
  AND quality_group_name IS NULL
  AND position = 18
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 20
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Remux-2160p'
  AND quality_group_name IS NULL
  AND position = 19
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 21
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'SDTV'
  AND quality_group_name IS NULL
  AND position = 20
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 22
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'TELECINE'
  AND quality_group_name IS NULL
  AND position = 21
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 23
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'TELESYNC'
  AND quality_group_name IS NULL
  AND position = 22
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 24
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Unknown'
  AND quality_group_name IS NULL
  AND position = 23
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 25
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WEBDL-480p'
  AND quality_group_name IS NULL
  AND position = 24
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 26
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WEBRip-480p'
  AND quality_group_name IS NULL
  AND position = 25
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 27
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WORKPRINT'
  AND quality_group_name IS NULL
  AND position = 26
  AND enabled = 0
  AND upgrade_until = 0;
-- --- END op 6985

-- --- BEGIN op 6986 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WEBDL-720p'
  AND quality_group_name IS NULL
  AND position = 4
  AND enabled = 0
  AND upgrade_until = 0;

DELETE FROM quality_profile_qualities
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WEBRip-720p'
  AND quality_group_name IS NULL
  AND position = 5
  AND enabled = 0
  AND upgrade_until = 0;

INSERT INTO quality_groups (quality_profile_name, name)
SELECT 'Movies 1080p HQ', 'WEB-720p'
WHERE NOT EXISTS (
  SELECT 1 FROM quality_groups
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND name = 'WEB-720p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 1080p HQ', 'WEB-720p', 'WEBDL-720p', 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND quality_group_name = 'WEB-720p'
    AND quality_name = 'WEBDL-720p'
);

INSERT INTO quality_group_members (quality_profile_name, quality_group_name, quality_name, position)
SELECT 'Movies 1080p HQ', 'WEB-720p', 'WEBRip-720p', 1
WHERE NOT EXISTS (
  SELECT 1 FROM quality_group_members
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND quality_group_name = 'WEB-720p'
    AND quality_name = 'WEBRip-720p'
);

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT 'Movies 1080p HQ', NULL, 'WEB-720p', 3, 1, 0
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_qualities
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND quality_name IS NULL
    AND quality_group_name = 'WEB-720p'
);

UPDATE quality_profile_qualities
SET position = 4
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_group_name = '2160p'
  AND quality_name IS NULL
  AND position = 3
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 5
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Bluray-480p'
  AND quality_group_name IS NULL
  AND position = 6
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 6
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Bluray-576p'
  AND quality_group_name IS NULL
  AND position = 7
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 7
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'BR-DISK'
  AND quality_group_name IS NULL
  AND position = 8
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 8
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'CAM'
  AND quality_group_name IS NULL
  AND position = 9
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 9
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'DVD'
  AND quality_group_name IS NULL
  AND position = 10
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 10
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'DVD-R'
  AND quality_group_name IS NULL
  AND position = 11
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 11
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'DVDSCR'
  AND quality_group_name IS NULL
  AND position = 12
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 12
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'HDTV-1080p'
  AND quality_group_name IS NULL
  AND position = 13
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 13
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'HDTV-2160p'
  AND quality_group_name IS NULL
  AND position = 14
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 14
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'HDTV-480p'
  AND quality_group_name IS NULL
  AND position = 15
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 15
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'HDTV-720p'
  AND quality_group_name IS NULL
  AND position = 16
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 16
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Raw-HD'
  AND quality_group_name IS NULL
  AND position = 17
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 17
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'REGIONAL'
  AND quality_group_name IS NULL
  AND position = 18
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 18
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Remux-1080p'
  AND quality_group_name IS NULL
  AND position = 19
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 19
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Remux-2160p'
  AND quality_group_name IS NULL
  AND position = 20
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 20
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'SDTV'
  AND quality_group_name IS NULL
  AND position = 21
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 21
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'TELECINE'
  AND quality_group_name IS NULL
  AND position = 22
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 22
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'TELESYNC'
  AND quality_group_name IS NULL
  AND position = 23
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 23
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'Unknown'
  AND quality_group_name IS NULL
  AND position = 24
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 24
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WEBDL-480p'
  AND quality_group_name IS NULL
  AND position = 25
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 25
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WEBRip-480p'
  AND quality_group_name IS NULL
  AND position = 26
  AND enabled = 0
  AND upgrade_until = 0;

UPDATE quality_profile_qualities
SET position = 26
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND quality_name = 'WORKPRINT'
  AND quality_group_name IS NULL
  AND position = 27
  AND enabled = 0
  AND upgrade_until = 0;
-- --- END op 6986

-- --- BEGIN op 6987 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 125
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'Special Edition'
  AND arr_type = 'radarr'
  AND score = 100;
-- --- END op 6987

-- --- BEGIN op 6988 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 20
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'CRIT'
  AND arr_type = 'radarr'
  AND score = 50;
-- --- END op 6988

-- --- BEGIN op 6989 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 20
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'IMF'
  AND arr_type = 'radarr'
  AND score = 75;
-- --- END op 6989

-- --- BEGIN op 6990 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 20
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'MA'
  AND arr_type = 'radarr'
  AND score = 100;
-- --- END op 6990

-- --- BEGIN op 6991 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = '7.1'
  AND arr_type = 'radarr'
  AND score = 5;
-- --- END op 6991

-- --- BEGIN op 6992 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'AMZN'
  AND arr_type = 'radarr'
  AND score = 10;
-- --- END op 6992

-- --- BEGIN op 6993 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'Atmos'
  AND arr_type = 'radarr'
  AND score = 50;
-- --- END op 6993

-- --- BEGIN op 6994 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'ATVP'
  AND arr_type = 'radarr'
  AND score = 25;
-- --- END op 6994

-- --- BEGIN op 6995 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 15
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'BCORE'
  AND arr_type = 'radarr'
  AND score = -500;
-- --- END op 6995

-- --- BEGIN op 6996 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'CRIT'
  AND arr_type = 'radarr'
  AND score = 20;
-- --- END op 6996

-- --- BEGIN op 6997 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'Dolby Digital'
  AND arr_type = 'radarr'
  AND score = 10;
-- --- END op 6997

-- --- BEGIN op 6998 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'Dolby Digital +'
  AND arr_type = 'radarr'
  AND score = 25;
-- --- END op 6998

-- --- BEGIN op 6999 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'DSNP'
  AND arr_type = 'radarr'
  AND score = 50;
-- --- END op 6999

-- --- BEGIN op 7000 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'DTS'
  AND arr_type = 'radarr'
  AND score = 10;
-- --- END op 7000

-- --- BEGIN op 7001 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'DTS-ES'
  AND arr_type = 'radarr'
  AND score = 10;
-- --- END op 7001

-- --- BEGIN op 7002 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'DTS-HD HRA'
  AND arr_type = 'radarr'
  AND score = 50;
-- --- END op 7002

-- --- BEGIN op 7003 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'DTS-HD MA'
  AND arr_type = 'radarr'
  AND score = 50;
-- --- END op 7003

-- --- BEGIN op 7004 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'DTS-X'
  AND arr_type = 'radarr'
  AND score = 100;
-- --- END op 7004

-- --- BEGIN op 7005 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'HDR10+'
  AND arr_type = 'radarr'
  AND score = 10;
-- --- END op 7005

-- --- BEGIN op 7006 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'HMAX'
  AND arr_type = 'radarr'
  AND score = 25;
-- --- END op 7006

-- --- BEGIN op 7007 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'IMAX'
  AND arr_type = 'radarr'
  AND score = 50;
-- --- END op 7007

-- --- BEGIN op 7008 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'IMAX Enhanced'
  AND arr_type = 'radarr'
  AND score = 50;
-- --- END op 7008

-- --- BEGIN op 7009 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'IMF'
  AND arr_type = 'radarr'
  AND score = 20;
-- --- END op 7009

-- --- BEGIN op 7010 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'iT'
  AND arr_type = 'radarr'
  AND score = 50;
-- --- END op 7010

-- --- BEGIN op 7011 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'MA'
  AND arr_type = 'radarr'
  AND score = 20;
-- --- END op 7011

-- --- BEGIN op 7012 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'MAX'
  AND arr_type = 'radarr'
  AND score = 25;
-- --- END op 7012

-- --- BEGIN op 7013 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'NF'
  AND arr_type = 'radarr'
  AND score = 10;
-- --- END op 7013

-- --- BEGIN op 7014 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'Remaster'
  AND arr_type = 'radarr'
  AND score = 25;
-- --- END op 7014

-- --- BEGIN op 7015 ( update quality_profile "Movies 1080p HQ" )
DELETE FROM quality_profile_custom_formats
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'TrueHD'
  AND arr_type = 'radarr'
  AND score = 100;
-- --- END op 7015

-- --- BEGIN op 7016 ( update quality_profile "Movies 1080p HQ" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies 1080p HQ', 'CRIT', 'radarr', 20
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND custom_format_name = 'CRIT'
    AND arr_type = 'radarr'
);
-- --- END op 7016

-- --- BEGIN op 7017 ( update quality_profile "Movies 1080p HQ" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies 1080p HQ', 'IMF', 'radarr', 20
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND custom_format_name = 'IMF'
    AND arr_type = 'radarr'
);
-- --- END op 7017

-- --- BEGIN op 7018 ( update quality_profile "Movies 1080p HQ" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies 1080p HQ', 'MA', 'radarr', 20
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND custom_format_name = 'MA'
    AND arr_type = 'radarr'
);
-- --- END op 7018

-- --- BEGIN op 7019 ( update quality_profile "Movies 1080p HQ" )
update "quality_profiles" set "minimum_custom_format_score" = 0 where "name" = 'Movies 1080p HQ' and "minimum_custom_format_score" = 500;
-- --- END op 7019

-- --- BEGIN op 7020 ( update quality_profile "Movies 1080p HQ" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies 1080p HQ', 'Dolby Vision', 'radarr', 1000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND custom_format_name = 'Dolby Vision'
    AND arr_type = 'radarr'
);
-- --- END op 7020

-- --- BEGIN op 7021 ( update quality_profile "Movies 1080p HQ" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies 1080p HQ', 'Dolby Vision (No HDR Fallback)', 'radarr', -10000
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND custom_format_name = 'Dolby Vision (No HDR Fallback)'
    AND arr_type = 'radarr'
);
-- --- END op 7021

-- --- BEGIN op 7022 ( update quality_profile "Movies 1080p HQ" )
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score)
SELECT 'Movies 1080p HQ', 'HDR', 'radarr', 500
WHERE NOT EXISTS (
  SELECT 1 FROM quality_profile_custom_formats
  WHERE quality_profile_name = 'Movies 1080p HQ'
    AND custom_format_name = 'HDR'
    AND arr_type = 'radarr'
);
-- --- END op 7022

-- --- BEGIN op 7023 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 100
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'Dolby Vision'
  AND arr_type = 'radarr'
  AND score = 1000;
-- --- END op 7023

-- --- BEGIN op 7024 ( update quality_profile "Movies 1080p HQ" )
UPDATE quality_profile_custom_formats
SET score = 50
WHERE quality_profile_name = 'Movies 1080p HQ'
  AND custom_format_name = 'HDR'
  AND arr_type = 'radarr'
  AND score = 500;
-- --- END op 7024
