-- source: COP.tq_crm.hte_tqc_group_systems  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'created_date')) AS created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRPSYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRPSYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpsys_code')) AS grpsys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRPSYS_ORG_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRPSYS_ORG_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpsys_org_grp_code')) AS grpsys_org_grp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRPSYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GRPSYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'grpsys_sys_code')) AS grpsys_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRPSYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRPSYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'grpsys_wef')) AS grpsys_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRPSYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRPSYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'grpsys_wet')) AS grpsys_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'modified_date')) AS modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'created_by')) AS created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GRPSYS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'GRPSYS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'grpsys_status')) AS grpsys_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'modified_by')) AS modified_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_group_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
