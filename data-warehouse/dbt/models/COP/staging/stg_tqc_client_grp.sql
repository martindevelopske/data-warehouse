-- source: COP.tq_crm.tqc_client_grp  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntg_code')) AS clntg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNG_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'clng_name')) AS clng_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_MIN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNT_MIN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_min')) AS clnt_min,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_MAX'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNT_MAX'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_max')) AS clnt_max,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_grp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
