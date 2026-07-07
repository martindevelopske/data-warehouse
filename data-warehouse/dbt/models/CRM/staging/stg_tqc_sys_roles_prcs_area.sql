-- source: CRM.tq_crm.tqc_sys_roles_prcs_area  topic: CRM_tq_crm_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_code') AS srpra_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_srprc_code') AS srpra_srprc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_sprca_code') AS srpra_sprca_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpra_grant_date') AS srpra_grant_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_medium
WHERE source_table = 'tqc_sys_roles_prcs_area'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
