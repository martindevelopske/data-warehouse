-- source: CRM.tq_crm.tqc_system_roles  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srl_code')  AS srl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'srl_sys_code') AS srl_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srl_name') AS srl_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srl_crt_date') AS srl_crt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srl_sht_desc') AS srl_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'srl_status') AS srl_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
