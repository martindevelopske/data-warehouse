-- source: CRM.tq_crm.tqc_ecm_setups  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'est_code')  AS est_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_url') AS est_ecm_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_username') AS est_ecm_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_password') AS est_ecm_password,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'est_sys_code') AS est_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'est_root_folder') AS est_root_folder,
  JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_proxy_user') AS est_ecm_proxy_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_proxy_pword') AS est_ecm_proxy_pword,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_ecm_setups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
