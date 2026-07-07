-- source: CRM.tq_crm.hte_tqc_sys_roles_prcs_area  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_code') AS srpra_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srpra_grant_date') AS srpra_grant_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_sprca_code') AS srpra_sprca_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_srprc_code') AS srpra_srprc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_sys_roles_prcs_area'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
