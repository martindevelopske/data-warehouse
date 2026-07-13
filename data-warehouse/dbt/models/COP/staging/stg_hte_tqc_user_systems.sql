-- source: COP.tq_crm.hte_tqc_user_systems  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usys_code')) AS usys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USYS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usys_created_date')) AS usys_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'USYS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'usys_modified_date')) AS usys_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USYS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usys_org_code')) AS usys_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_ORG_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USYS_ORG_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usys_org_grp_code')) AS usys_org_grp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usys_sys_code')) AS usys_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USYS_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usys_usr_code')) AS usys_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'USYS_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'usys_wef')) AS usys_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'USYS_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'usys_wet')) AS usys_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'USYS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'usys_created_by')) AS usys_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USYS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'USYS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'usys_modified_by')) AS usys_modified_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_user_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
