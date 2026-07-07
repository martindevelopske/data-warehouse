-- source: GIB.tq_gis.gin_treaties  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trs_code')  AS trs_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trs_sht_desc') AS trs_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trs_trt_code') AS trs_trt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trs_trt_sht_desc') AS trs_trt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trs_name') AS trs_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'trs_trtg_code') AS trs_trtg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trs_trtg_sht_desc') AS trs_trtg_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_treaties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
