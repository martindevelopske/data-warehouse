-- source: GIB.tq_gis.gin_user_clm_status_audit  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucla_code') AS ucla_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucla_new_ucls_code') AS ucla_new_ucls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ucla_prev_ucls_code') AS ucla_prev_ucls_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucla_cmb_claim_no') AS ucla_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucla_dt_changed') AS ucla_dt_changed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucla_usr_username') AS ucla_usr_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ucla_active') AS ucla_active,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_user_clm_status_audit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
