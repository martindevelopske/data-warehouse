-- source: GIB.tq_gis.gin_temp_trans  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'session_id') AS session_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ipu_code')  AS ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polin_code') AS polin_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prp_code')  AS prp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_batch_no') AS pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_status') AS ipu_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_action_type') AS ipu_action_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ipu_cert_no') AS ipu_cert_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'gin_temp_trans'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
