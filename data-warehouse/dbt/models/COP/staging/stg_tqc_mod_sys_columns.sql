-- source: COP.tq_crm.tqc_mod_sys_columns  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TMSC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TMSC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmsc_code')) AS tmsc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TMSC_COLUMN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TMSC_COLUMN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tmsc_column_name')) AS tmsc_column_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TMSC_TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TMSC_TABLE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tmsc_table_name')) AS tmsc_table_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TMSC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TMSC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tmsc_desc')) AS tmsc_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TMSC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TMSC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmsc_sys_code')) AS tmsc_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_mod_sys_columns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
