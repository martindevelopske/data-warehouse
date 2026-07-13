-- source: COP.tq_crm.tqc_sys_mod_subunits  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsms_code')) AS tsms_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMS_TSM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMS_TSM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsms_tsm_code')) AS tsms_tsm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsms_sht_desc')) AS tsms_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsms_desc')) AS tsms_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMS_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMS_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsms_order')) AS tsms_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMS_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMS_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsms_prod_code')) AS tsms_prod_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_mod_subunits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
