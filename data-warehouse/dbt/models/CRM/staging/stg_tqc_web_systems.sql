-- source: CRM.tq_crm.tqc_web_systems  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sys_code')  AS sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_sht_desc') AS sys_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_name') AS sys_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_main_form_name') AS sys_main_form_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_active') AS sys_active,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_dbase_username') AS sys_dbase_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_dbase_password') AS sys_dbase_password,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_dbase_string') AS sys_dbase_string,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_path') AS sys_path,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sys_org_code') AS sys_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_agn_main_frm_name') AS sys_agn_main_frm_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
