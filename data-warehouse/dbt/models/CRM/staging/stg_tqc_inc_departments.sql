-- source: CRM.tq_crm.tqc_inc_departments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'idep_code') AS idep_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idep_sht_desc') AS idep_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idep_desc') AS idep_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'idep_sys_code') AS idep_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'idep_brn_code') AS idep_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'idep_brn_sht_desc') AS idep_brn_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_inc_departments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
