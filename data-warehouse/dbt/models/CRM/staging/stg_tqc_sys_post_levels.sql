-- source: CRM.tq_crm.tqc_sys_post_levels  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'syspl_sys_code') AS syspl_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'syspl_code') AS syspl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'syspl_sht_desc') AS syspl_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'syspl_desc') AS syspl_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'syspl_ranking') AS syspl_ranking,
  JSONExtractString(if(op = 'd', before_data, after_data), 'syspl_wef') AS syspl_wef,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_post_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
