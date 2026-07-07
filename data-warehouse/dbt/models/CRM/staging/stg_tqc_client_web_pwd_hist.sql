-- source: CRM.tq_crm.tqc_client_web_pwd_hist  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cwwph_code') AS cwwph_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cwwph_acwa_code') AS cwwph_acwa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cwwph_acwa_username') AS cwwph_acwa_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cwwph_pwd') AS cwwph_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cwwph_pwd_change_dt') AS cwwph_pwd_change_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acwa_pwd_change_by') AS acwa_pwd_change_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_web_pwd_hist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
