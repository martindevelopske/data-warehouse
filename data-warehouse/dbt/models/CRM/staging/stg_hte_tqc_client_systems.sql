-- source: CRM.tq_crm.hte_tqc_client_systems  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_clnt_code') AS csys_clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_code') AS csys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csys_created_date') AS csys_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csys_modified_date') AS csys_modified_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'csys_sys_code') AS csys_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csys_wef') AS csys_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csys_wet') AS csys_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csys_created_by') AS csys_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'csys_modified_by') AS csys_modified_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_client_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
