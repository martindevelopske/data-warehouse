-- source: GIB.tq_gis.gin_holiday_journey_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hjs_code')  AS hjs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hjs_ipu_code') AS hjs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'his_journey') AS his_journey,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hjs_qr_code') AS hjs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hjs_qsr_code') AS hjs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_holiday_journey_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
