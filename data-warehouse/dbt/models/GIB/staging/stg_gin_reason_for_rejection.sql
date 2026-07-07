-- source: GIB.tq_gis.gin_reason_for_rejection  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rfrj_code') AS rfrj_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rfrj_desc') AS rfrj_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rfrj_status') AS rfrj_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_reason_for_rejection'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
