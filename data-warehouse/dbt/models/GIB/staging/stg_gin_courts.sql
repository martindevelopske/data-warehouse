-- source: GIB.tq_gis.gin_courts  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'co_code')   AS co_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'co_name')  AS co_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'co_ct_code') AS co_ct_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_courts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
