-- source: GIB.tq_gis.gin_screens_data_migration  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'scr_code') AS scr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scr_id')    AS scr_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_screens_data_migration'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
