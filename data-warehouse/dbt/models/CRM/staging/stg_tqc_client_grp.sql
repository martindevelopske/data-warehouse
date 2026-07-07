-- source: CRM.tq_crm.tqc_client_grp  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntg_code') AS clntg_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clng_name') AS clng_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_min')  AS clnt_min,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_max')  AS clnt_max,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_grp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
