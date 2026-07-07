-- source: CRM.tq_crm.tqc_sys_roles_processes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srprc_code') AS srprc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srprc_srls_code') AS srprc_srls_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srprc_sprc_code') AS srprc_sprc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srprc_grant_date') AS srprc_grant_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_roles_processes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
