-- source: CRM.tq_crm.tqc_web_system_auth_areas  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'saa_code')  AS saa_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'saa_sys_code') AS saa_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'saa_sht_desc') AS saa_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'saa_name') AS saa_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_web_system_auth_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
