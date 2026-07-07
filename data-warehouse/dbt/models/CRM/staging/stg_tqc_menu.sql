-- source: CRM.tq_crm.tqc_menu  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'menu_code') AS menu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'menu_sys_code') AS menu_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'menu_name') AS menu_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'menu_label') AS menu_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'menu_type') AS menu_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'menu_obj_code') AS menu_obj_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'menu_menu_code') AS menu_menu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'menu_org_type_show') AS menu_org_type_show,
  JSONExtractString(if(op = 'd', before_data, after_data), 'menu_brk_label') AS menu_brk_label,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_menu'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
