-- source: GIB.tq_gis.gin_pol_audit  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paud_code') AS paud_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paud_pol_policy_no') AS paud_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paud_pol_batch_no') AS paud_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paud_pol_ren_endos_no') AS paud_pol_ren_endos_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paud_user') AS paud_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paud_date_time') AS paud_date_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'paud_tran_no') AS paud_tran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'paud_tran_type') AS paud_tran_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
