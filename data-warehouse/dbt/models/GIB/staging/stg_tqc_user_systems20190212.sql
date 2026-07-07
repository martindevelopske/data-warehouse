-- source: GIB.tq_gis.tqc_user_systems20190212  topic: GIB_tq_gis_reference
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
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sys_kba_code') AS sys_kba_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_signature_path') AS sys_signature_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_template') AS sys_template,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_reports_path') AS sys_reports_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sys_cou_code') AS sys_cou_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_user_systems20190212'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
