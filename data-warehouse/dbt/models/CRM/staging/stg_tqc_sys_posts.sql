-- source: CRM.tq_crm.tqc_sys_posts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_sys_code') AS spost_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_syspl_code') AS spost_syspl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_parent_spost_code') AS spost_parent_spost_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_code') AS spost_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spost_sht_desc') AS spost_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spost_desc') AS spost_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spost_remarks') AS spost_remarks,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spost_wef') AS spost_wef,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_brn_code') AS spost_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'spost_subdiv_osd_code') AS spost_subdiv_osd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'spost_usr_code') AS spost_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_posts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
