-- source: COP.tq_crm.tqc_systems  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sys_code')) AS sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_sht_desc')) AS sys_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_name')) AS sys_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_MAIN_FORM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_MAIN_FORM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_main_form_name')) AS sys_main_form_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_active')) AS sys_active,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_DBASE_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_DBASE_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_dbase_username')) AS sys_dbase_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_DBASE_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_DBASE_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_dbase_password')) AS sys_dbase_password,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_DBASE_STRING'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_DBASE_STRING'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_dbase_string')) AS sys_dbase_string,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_path')) AS sys_path,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SYS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sys_org_code')) AS sys_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_AGN_MAIN_FRM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_AGN_MAIN_FRM_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_agn_main_frm_name')) AS sys_agn_main_frm_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_KBA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SYS_KBA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sys_kba_code')) AS sys_kba_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_SIGNATURE_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_SIGNATURE_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_signature_path')) AS sys_signature_path,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_TEMPLATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_TEMPLATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_template')) AS sys_template,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_REPORTS_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_REPORTS_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_reports_path')) AS sys_reports_path,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_COU_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_COU_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_cou_code')) AS sys_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_created_by')) AS sys_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_created_date')) AS sys_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_modified_by')) AS sys_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_modified_date')) AS sys_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_IS_CORE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SYS_IS_CORE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sys_is_core')) AS sys_is_core,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SYS_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SYS_GRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sys_grp_code')) AS sys_grp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
