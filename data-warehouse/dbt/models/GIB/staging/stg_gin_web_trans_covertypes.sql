-- source: GIB.tq_gis.gin_web_trans_covertypes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'covt_code') AS covt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trans_code') AS trans_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_trans_covertypes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
