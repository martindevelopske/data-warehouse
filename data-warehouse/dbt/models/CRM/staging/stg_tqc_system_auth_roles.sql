-- source: CRM.tq_crm.tqc_system_auth_roles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_code')  AS sar_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sar_name') AS sar_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_sys_code') AS sar_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_debit_limit') AS sar_debit_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_credit_limit') AS sar_credit_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_saa_code') AS sar_saa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_pro_code') AS sar_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sar_pro_sht_desc') AS sar_pro_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_auth_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
