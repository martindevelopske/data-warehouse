-- source: GIB.tq_gis.gin_schedule_mapping  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_code')  AS ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'web_ipu_code') AS web_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_batch_number') AS pol_batch_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_schedule_mapping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
