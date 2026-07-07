-- source: GIB.tq_gis.gin_web_schedule_validation  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch_code')  AS sch_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch_qr_code') AS sch_qr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sch_status') AS sch_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_schedule_validation'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
