-- source: CRM.tq_crm.tqc_tax_auth  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'auth_code') AS auth_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'auth_sht_code') AS auth_sht_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'auth_name') AS auth_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_tax_auth'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
