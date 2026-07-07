-- source: CRM.tq_crm.tqc_sys_prcss_subarea_lvls  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_code') AS spsal_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_sprsa_code') AS spsal_sprsa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_spsat_code') AS spsal_spsat_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_level') AS spsal_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spsal_approver_type') AS spsal_approver_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_approver_id') AS spsal_approver_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_prcss_subarea_lvls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
