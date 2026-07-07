-- source: GIB.tq_gis.gin_log_web_responses  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'res_code')  AS res_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'res_desc') AS res_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'res_ref_no') AS res_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'res_date') AS res_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'res_type') AS res_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'res_pol_batch_no') AS res_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'res_ipu_code') AS res_ipu_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_log_web_responses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
