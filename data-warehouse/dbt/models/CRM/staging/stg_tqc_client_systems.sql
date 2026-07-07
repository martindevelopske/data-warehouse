-- source: CRM.tq_crm.tqc_client_systems  topic: CRM_tq_crm_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_code') AS csys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_clnt_code') AS csys_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_sys_code') AS csys_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csys_wef') AS csys_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csys_wet') AS csys_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_high
WHERE source_table = 'tqc_client_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
