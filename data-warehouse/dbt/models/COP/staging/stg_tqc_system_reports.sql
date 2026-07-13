-- source: COP.tq_crm.tqc_system_reports  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_code')) AS rpt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_sys_code')) AS rpt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_name')) AS rpt_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_description')) AS rpt_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_DATA_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_DATA_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_data_file')) AS rpt_data_file,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_APPLCTN_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_APPLCTN_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_applctn_level')) AS rpt_applctn_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_active')) AS rpt_active,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_RSM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RPT_RSM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rpt_rsm_code')) AS rpt_rsm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_ORDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_ORDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_order')) AS rpt_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_PRNT_SRV_APPL'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_PRNT_SRV_APPL'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_prnt_srv_appl')) AS rpt_prnt_srv_appl,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_PRINT_SRVC_APPL'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_PRINT_SRVC_APPL'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_print_srvc_appl')) AS rpt_print_srvc_appl,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_sht_desc')) AS rpt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_UPDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_UPDATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_update')) AS rpt_update,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_visible')) AS rpt_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RPT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RPT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rpt_type')) AS rpt_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_reports'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
