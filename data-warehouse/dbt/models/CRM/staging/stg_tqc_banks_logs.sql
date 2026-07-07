-- source: CRM.tq_crm.tqc_banks_logs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkl_code') AS bnkl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_bank_old') AS bnkl_bank_old,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_bank_curr') AS bnkl_bank_curr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_bank_new') AS bnkl_bank_new,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_user') AS bnkl_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_action') AS bnkl_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_date') AS bnkl_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkl_bnk_code') AS bnkl_bnk_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_banks_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
