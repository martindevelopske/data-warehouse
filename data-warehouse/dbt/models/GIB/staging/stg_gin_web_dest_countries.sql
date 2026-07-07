-- source: GIB.tq_gis.gin_web_dest_countries  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wdest_cou_id') AS wdest_cou_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wdest_quot_code') AS wdest_quot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wdest_type') AS wdest_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_dest_countries'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
