-- source: CRM.tq_crm.tqc_accounts  topic: CRM_tq_crm_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acc_code')  AS acc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acc_type') AS acc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acc_type_code') AS acc_type_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_medium
WHERE source_table = 'tqc_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
