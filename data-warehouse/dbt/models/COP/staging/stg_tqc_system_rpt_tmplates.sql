-- source: COP.tq_crm.tqc_system_rpt_tmplates  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpt_code')) AS srpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpt_sys_code')) AS srpt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_name')) AS srpt_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_description')) AS srpt_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_DATA_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPT_DATA_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_data_file')) AS srpt_data_file,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_APPLCTN_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPT_APPLCTN_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_applctn_level')) AS srpt_applctn_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_active')) AS srpt_active,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_SYS_XML'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPT_SYS_XML'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_sys_xml')) AS srpt_sys_xml,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_SYS_TMP'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPT_SYS_TMP'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_sys_tmp')) AS srpt_sys_tmp,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_CUS_XML'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPT_CUS_XML'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_cus_xml')) AS srpt_cus_xml,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPT_CUS_TMP'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPT_CUS_TMP'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpt_cus_tmp')) AS srpt_cus_tmp,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_rpt_tmplates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
