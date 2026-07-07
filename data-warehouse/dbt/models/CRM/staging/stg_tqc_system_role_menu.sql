-- source: CRM.tq_crm.tqc_system_role_menu  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srm_srl_code') AS srm_srl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srm_menu_code') AS srm_menu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srm_grant_date') AS srm_grant_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_role_menu'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
