-- source: COP.tq_crm.tqc_sys_post_levels  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYSPL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SYSPL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'syspl_sys_code')) AS syspl_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYSPL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SYSPL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'syspl_code')) AS syspl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYSPL_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYSPL_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'syspl_sht_desc')) AS syspl_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYSPL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYSPL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'syspl_desc')) AS syspl_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYSPL_RANKING'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SYSPL_RANKING'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'syspl_ranking')) AS syspl_ranking,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYSPL_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYSPL_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'syspl_wef')) AS syspl_wef,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_post_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
