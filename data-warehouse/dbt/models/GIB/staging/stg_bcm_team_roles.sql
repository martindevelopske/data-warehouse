-- source: GIB.tq_gis.bcm_team_roles  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'team_code') AS team_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'staffno')  AS staffno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'designation') AS designation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bcmrole')  AS bcmrole,
  JSONExtractString(if(op = 'd', before_data, after_data), 'responsibilities') AS responsibilities,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'bcm_team_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
