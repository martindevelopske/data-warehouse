-- source: GIB.tq_gis.gin_audit_logs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'audl_code') AS audl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'audl_session_id') AS audl_session_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'audl_username') AS audl_username,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'audl_pol_batch_no') AS audl_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'audl_claim_no') AS audl_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'audl_pol_policy_no') AS audl_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'audl_changes') AS audl_changes,
  JSONExtractString(if(op = 'd', before_data, after_data), 'audl_date') AS audl_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_audit_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
