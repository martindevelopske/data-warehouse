-- source: CRM.tq_crm.tqc_users_prev_posts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrpp_code') AS usrpp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrpp_sys_code') AS usrpp_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrpp_spost_code') AS usrpp_spost_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrpp_wef') AS usrpp_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrpp_wet') AS usrpp_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_users_prev_posts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
