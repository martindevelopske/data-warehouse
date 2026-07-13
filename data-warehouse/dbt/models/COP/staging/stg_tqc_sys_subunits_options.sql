-- source: COP.tq_crm.tqc_sys_subunits_options  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSSO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsso_code')) AS tsso_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSO_TSMSD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSSO_TSMSD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsso_tsmsd_code')) AS tsso_tsmsd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSO_OPTION_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSSO_OPTION_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsso_option_name')) AS tsso_option_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSO_OPTION_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSSO_OPTION_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsso_option_desc')) AS tsso_option_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSO_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSSO_ORDER'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsso_order')) AS tsso_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSSO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsso_type')) AS tsso_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_subunits_options'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
