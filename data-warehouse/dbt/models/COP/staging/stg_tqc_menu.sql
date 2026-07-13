-- source: COP.tq_crm.tqc_menu  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MENU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MENU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'menu_code')) AS menu_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MENU_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MENU_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'menu_sys_code')) AS menu_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MENU_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'MENU_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'menu_name')) AS menu_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MENU_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'MENU_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'menu_label')) AS menu_label,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MENU_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MENU_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'menu_type')) AS menu_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MENU_OBJ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MENU_OBJ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'menu_obj_code')) AS menu_obj_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MENU_MENU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MENU_MENU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'menu_menu_code')) AS menu_menu_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MENU_ORG_TYPE_SHOW'), JSONExtractString(if(op = 'd', before_data, after_data), 'MENU_ORG_TYPE_SHOW'), JSONExtractString(if(op = 'd', before_data, after_data), 'menu_org_type_show')) AS menu_org_type_show,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MENU_BRK_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'MENU_BRK_LABEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'menu_brk_label')) AS menu_brk_label,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_menu'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
