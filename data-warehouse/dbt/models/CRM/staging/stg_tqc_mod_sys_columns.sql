-- source: CRM.tq_crm.tqc_mod_sys_columns  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmsc_code') AS tmsc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmsc_column_name') AS tmsc_column_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmsc_table_name') AS tmsc_table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmsc_desc') AS tmsc_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmsc_sys_code') AS tmsc_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_mod_sys_columns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
