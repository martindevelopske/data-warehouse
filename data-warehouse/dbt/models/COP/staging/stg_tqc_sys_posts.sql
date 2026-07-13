-- source: COP.tq_crm.tqc_sys_posts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPOST_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_sys_code')) AS spost_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_SYSPL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPOST_SYSPL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_syspl_code')) AS spost_syspl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_PARENT_SPOST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPOST_PARENT_SPOST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_parent_spost_code')) AS spost_parent_spost_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPOST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_code')) AS spost_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPOST_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spost_sht_desc')) AS spost_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPOST_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spost_desc')) AS spost_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPOST_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'spost_remarks')) AS spost_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPOST_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'spost_wef')) AS spost_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPOST_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_brn_code')) AS spost_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_SUBDIV_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPOST_SUBDIV_OSD_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spost_subdiv_osd_code')) AS spost_subdiv_osd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPOST_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPOST_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_usr_code')) AS spost_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_posts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
