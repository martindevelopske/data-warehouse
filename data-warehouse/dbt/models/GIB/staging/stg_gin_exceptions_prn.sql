-- source: GIB.tq_gis.gin_exceptions_prn  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'exc_code')  AS exc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exc_head') AS exc_head,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exc_wording') AS exc_wording,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'exc_det_code') AS exc_det_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_exceptions_prn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
